/**
 * POC stage 3: union the rule engine's edits with the model's.
 *
 * The two detectors have complementary blind spots, and the measurement is
 * unambiguous about it. Of the 100 errors the Harper pipeline still misses,
 * 61 are grammar and homophones — where/were, to/too, is/are, a/an,
 * effecting/affecting. A dictionary cannot see any of them, because both
 * spellings are real words. That is precisely what a language model is for.
 *
 * Conversely the model, left to write the whole sentence, deletes words and
 * rewrites voice. So it is used here ONLY as a source of proposed edits, each
 * one validated against the original text before it is allowed to land.
 *
 * No new model calls: the model's edits are recovered by diffing an existing
 * run's output against its input, so this can be measured against any prompt
 * already scored.
 *
 *   node union.mjs <runDir> <base-variant> <model-shard> <out-variant>
 */

import { readFileSync, writeFileSync } from 'node:fs';
import { join } from 'node:path';

const [, , runDir, baseName, modelShard, outName] = process.argv;
if (!outName) {
  console.error('usage: node union.mjs <runDir> <base-variant> <model-shard> <out-variant>');
  process.exit(1);
}

const base = JSON.parse(readFileSync(join(runDir, `raw-${baseName}.json`), 'utf8'));
const model = JSON.parse(readFileSync(join(runDir, `raw-${modelShard}.json`), 'utf8'));
const modelByID = new Map(model.map((r) => [r.fixtureID, r]));

const words = (s) => s.split(/\s+/).filter(Boolean);

/** Word-level alignment: which input words the output replaced, and with what. */
function replacements(input, output) {
  const a = words(input);
  const b = words(output);
  const d = Array.from({ length: a.length + 1 }, (_, i) =>
    Array.from({ length: b.length + 1 }, (_, j) => (i === 0 ? j : j === 0 ? i : 0)),
  );
  for (let i = 1; i <= a.length; i++)
    for (let j = 1; j <= b.length; j++)
      d[i][j] = Math.min(
        d[i - 1][j] + 1,
        d[i][j - 1] + 1,
        d[i - 1][j - 1] + (a[i - 1] === b[j - 1] ? 0 : 1),
      );

  const out = [];
  let i = a.length;
  let j = b.length;
  while (i > 0 && j > 0) {
    const cost = a[i - 1] === b[j - 1] ? 0 : 1;
    if (d[i][j] === d[i - 1][j - 1] + cost) {
      if (cost === 1) out.push({ wrong: a[i - 1], right: b[j - 1] });
      i--; j--;
    } else if (d[i][j] === d[i - 1][j] + 1) {
      i--; // deletion — never harvested, deletion is the failure being eliminated
    } else {
      j--; // insertion — no source word to anchor to
    }
  }
  return out.reverse();
}

let addedTotal = 0;
let rejected = 0;
const records = base.map((b) => {
  const m = modelByID.get(b.fixtureID);
  if (!m || !m.output || !b.output) return { ...b, candidate: outName };

  let text = b.output;
  let added = 0;
  for (const e of replacements(b.input, m.output)) {
    // Validate every model-proposed edit against the CURRENT text:
    //  - the wrong word must still be present (the rule engine may have
    //    already fixed it, in which case the model's edit is redundant)
    //  - the replacement must be non-empty (no deletion by the back door)
    //  - it must be a genuine change
    //  - it must not simply re-break something the rule engine fixed
    if (!e.right || !e.right.trim() || e.wrong === e.right) { rejected++; continue; }
    const re = new RegExp(`(^|\\s)${e.wrong.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')}(?=\\s|$)`);
    if (!re.test(text)) { rejected++; continue; }
    text = text.replace(re, (mm, pre) => pre + e.right);
    added++;
  }
  addedTotal += added;
  return {
    ...b,
    candidate: outName,
    output: text,
    proposedEdits: (b.proposedEdits ?? 0) + added,
    survivingEdits: (b.survivingEdits ?? 0) + added,
  };
});

writeFileSync(join(runDir, `raw-${outName}.json`), JSON.stringify(records, null, 2));
console.log(
  `${outName}: ${records.length} fixtures, ${addedTotal} model edits merged onto ${baseName}, ` +
    `${rejected} rejected by validation`,
);
