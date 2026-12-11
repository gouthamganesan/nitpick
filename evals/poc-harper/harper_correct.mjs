/**
 * POC: run Harper over the same fixture set the model prompts were scored on,
 * and emit records in the harness's RunRecord shape so tools/report_html.py
 * scores them side by side with the model candidates.
 *
 * Harper is not a prompt, so forcing it through the prompt-candidate
 * abstraction in the Swift harness would be the wrong shape. It writes its own
 * raw-<name>.json shard instead, which is all the reporter needs.
 *
 *   node harper_correct.mjs <runDir> [--variant harper|harper-terminal]
 *
 * Variants:
 *   harper           apply Harper's top suggestion for every lint
 *   harper-terminal  the same, plus the deterministic terminal-punctuation rule
 *
 * The second exists because 69% of every error the model missed was the same
 * habit: not adding the full stop. That is a rule, not a judgement, and this
 * measures exactly what the rule is worth.
 */

import { LocalLinter, Dialect } from 'harper.js';
import { binaryInlined } from 'harper.js/binaryInlined';
import { readFileSync, writeFileSync, readdirSync, mkdirSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';

const here = dirname(fileURLToPath(import.meta.url));
const evalsRoot = join(here, '..');

const runDir = process.argv[2];
if (!runDir) {
  console.error('usage: node harper_correct.mjs <runDir> [--variant NAME]');
  process.exit(1);
}
const vi = process.argv.indexOf('--variant');
const variant = vi > -1 ? process.argv[vi + 1] : 'harper';
// `guarded` and `hybrid` both build on the guarded base — the proper-noun and
// lint-kind filters are the floor, and hybrid only changes WHICH candidate is
// chosen once a lint has survived them.
const guarded = variant.includes('guarded') || variant.includes('hybrid');
const withTerminal = variant.includes('terminal') || guarded;

/**
 * Lint kinds that are in scope for a spelling/grammar/punctuation tool.
 *
 * Measured over the 261 fixtures: Capitalization fires 161 times and damages
 * already-correct text ZERO times. Spelling fires 153 times and causes 11 of
 * the 13 clean-text failures. WordChoice causes the other 2. Style,
 * Enhancement, Redundancy and Miscellaneous are "improve your writing"
 * suggestions — out of scope by the product definition, and the source of
 * `roadmap` -> `road map` and `300ms` -> `300 milliseconds`.
 */
const ALLOWED_KINDS = new Set([
  'Capitalization', 'Spelling', 'Typo', 'Grammar', 'Agreement',
  'Punctuation', 'BoundaryError',
]);

/**
 * Every clean-text failure Harper produced was the same shape: it "corrected" a
 * proper noun or an acronym it did not know. Arvind -> Alvin, Karthik -> Kathie,
 * Ajith -> Alioth, Priya -> Oriya, NPS -> NES, API -> ape.
 *
 * A dictionary cannot contain your colleagues' names, so the right move is to
 * decline rather than guess. Skip a *spelling* suggestion when the word is
 * capitalised somewhere other than the start of the text, or is an all-caps
 * token — both are far more likely to be a name, a product or an initialism
 * than a misspelling.
 */
/**
 * Spans no corrector may touch: code, URLs, @mentions, paths, endpoints,
 * work-item keys, query params, filenames.
 *
 * Harper spell-checks inside all of these, and the results are exactly as bad
 * as they sound: `@arvind` -> `@around`, `fixtures/*.json` -> `fixtures/*.job`,
 * `/v2/merchants/{id}` -> `/vi/merchants/{id}`, `?limit=` -> `?Limit=`.
 * A dictionary has no business inside a URL, so the fix is a hard exclusion
 * rather than a better dictionary.
 */
const PROTECTED = [
  /`[^`]*`/g,                          // `inline code`
  /```[\s\S]*?```/g,                   // fenced blocks
  /\bhttps?:\/\/\S+/gi,                // URLs
  /\bwww\.\S+/gi,
  /@[A-Za-z0-9_.-]+/g,                 // @mentions
  /\B\/[A-Za-z0-9_{}\/.-]+/g,          // /v2/merchants/{id}/products
  /\?[A-Za-z0-9_]+=/g,                 // ?limit=  ?cursor=
  /\b[A-Za-z0-9_-]+\.(json|md|swift|js|mjs|py|ts|txt|png|pdf|yaml|yml|toml|sh)\b/gi,
  /\b[A-Z]{2,}-\d+\b/g,                // BUILD-42
  /\b[vV]\d+(\.\d+)*\b/g,              // v1, v2.1
  /\b\w+\(\)/g,                        // prewarm()
  /\b\d+(\.\d+)?(ms|s|kb|mb|gb|px|%)\b/gi,
  /\*[\w.*/-]+\*?/g,                   // globs like *.json
];

function protectedRanges(text) {
  const ranges = [];
  for (const re of PROTECTED) {
    re.lastIndex = 0;
    let m;
    while ((m = re.exec(text)) !== null) {
      ranges.push([m.index, m.index + m[0].length]);
      if (m[0].length === 0) re.lastIndex++;
    }
  }
  return ranges;
}

function overlapsProtected(ranges, start, end) {
  return ranges.some(([a, b]) => start < b && end > a);
}

/**
 * Contractions where the bare form is not itself a normal English word, so
 * inserting the apostrophe is safe without reading the context.
 *
 * Deliberately excludes `its`, `lets`, `ill`, `wont`, `were` and `shed` — each
 * is a real word, and "fixing" it is the confident-wrong-word failure this
 * project exists to avoid. Those stay the model's problem.
 */
const CONTRACTIONS = new Map(Object.entries({
  dont: "don't", cant: "can't", isnt: "isn't", arent: "aren't",
  wasnt: "wasn't", werent: "weren't", hasnt: "hasn't", havent: "haven't",
  hadnt: "hadn't", doesnt: "doesn't", didnt: "didn't", couldnt: "couldn't",
  shouldnt: "shouldn't", wouldnt: "wouldn't", youre: "you're", theyre: "they're",
  weve: "we've", ive: "I've", im: "I'm", thats: "that's", whats: "what's",
  wheres: "where's", theres: "there's", heres: "here's", youve: "you've",
  wouldve: "would've", couldve: "could've", shouldve: "should've",
  aint: "ain't", mustnt: "mustn't", neednt: "needn't", theyve: "they've",
  theyll: "they'll", youll: "you'll", weren: "weren't",
}));

function fixContractions(text, ranges) {
  return text.replace(/\b[A-Za-z]+\b/g, (word, offset) => {
    if (overlapsProtected(ranges, offset, offset + word.length)) return word;
    const fixed = CONTRACTIONS.get(word.toLowerCase());
    if (!fixed) return word;
    // Preserve the writer's capitalisation of the first letter.
    return word[0] === word[0].toUpperCase()
      ? fixed[0].toUpperCase() + fixed.slice(1)
      : fixed;
  });
}

function looksLikeName(text, source, start) {
  if (/^[A-Z0-9][A-Z0-9.]{1,}$/.test(text)) return true; // NPS, API, OTP, BUILD-87
  if (!/^[A-Z]/.test(text)) return false;
  const before = source.slice(0, start).trimEnd();
  if (before === '') return false; // sentence-initial capital is just grammar
  return !/[.?!]$/.test(before); // mid-sentence capital => proper noun
}

// ---------------------------------------------------------------- fixtures

const fixturesDir = join(evalsRoot, 'fixtures');
const fixtures = readdirSync(fixturesDir)
  .filter((f) => f.endsWith('.json'))
  .sort()
  .flatMap((f) => JSON.parse(readFileSync(join(fixturesDir, f), 'utf8')));

// ---------------------------------------------------------------- terminal rule

const QUESTION =
  /^(what|why|when|where|who|whom|whose|which|how|is|are|was|were|do|does|did|can|could|should|would|will|shall|have|has|had|any|anyone|anybody)\b/i;
const COMMIT_PREFIX =
  /^(fix|feat|chore|refactor|docs|test|perf|build|ci|style|revert)(\([^)]*\))?:\s/i;

/**
 * A bare commit subject — "Fix race condition in message send retry" — with no
 * conventional-commit prefix to give it away. Caught by the app session: the
 * colon form was the only one excluded, so every plain imperative subject was
 * getting a full stop appended, which is damage.
 *
 * The signature is narrow on purpose: one line, short, opens with an imperative
 * verb, and carries no subject pronoun or comma. "Fix the badge" matches;
 * "we should fix the badge" does not, and neither does anything with a clause.
 */
const IMPERATIVE = new Set(('fix|add|remove|update|refactor|bump|drop|move|rename|'
  + 'handle|prevent|revert|support|allow|disable|enable|make|use|avoid|cache|'
  + 'expose|extract|inline|guard|skip|split|merge|wire|port|clean|correct|'
  + 'restore|replace|reduce|improve|implement').split('|'));
const PRONOUNS = new Set(['i', 'we', 'you', 'he', 'she', 'it', 'they', 'this', 'that', "let's", 'lets']);

function looksLikeCommitSubject(text) {
  const t = text.trim();
  if (t.includes('\n') || t.includes(',') || t.includes(';')) return false;
  const w = t.split(/\s+/);
  if (w.length < 3 || w.length > 12) return false;
  if (!IMPERATIVE.has(w[0].toLowerCase())) return false;
  return !w.some((x) => PRONOUNS.has(x.toLowerCase()));
}

/**
 * Add the terminal mark to something that reads as a complete sentence.
 *
 * Deliberately conservative, because this runs without confirmation on the
 * user's text: fragments, one and two word replies, commit messages, headings,
 * table rows and code all keep their bare ending. Only the FINAL clause decides
 * between a full stop and a question mark — "What is the ETA? Nobody knows"
 * opens as a question and closes as a statement.
 */
function addTerminal(text) {
  const lines = text.split('\n');
  return lines
    .map((line) => {
      const t = line.trimEnd();
      if (!t) return line;
      if (/^\s*(#{1,6}\s|\||```|>)/.test(t)) return line;
      if (COMMIT_PREFIX.test(t.trim())) return line;
      if (looksLikeCommitSubject(t)) return line;
      if (/[.?!:;`]$/.test(t)) return line;
      const bullet = t.match(/^(\s*[-*+]\s+)(.*)$/);
      const body = bullet ? bullet[2] : t;
      if (body.split(/\s+/).length <= 2) return line;
      const last = body.split(/(?<=[.?!])\s+/).pop();
      const mark = QUESTION.test(last.replace(/^[\W_]+/, '')) ? '?' : '.';
      return line.replace(/\s*$/, '') + mark;
    })
    .join('\n');
}

// ---------------------------------------------------------------- apply lints

/**
 * Apply Harper's suggestions to the source text.
 *
 * Two rules that matter, both learned from the model's failures:
 *  - Only REPLACE-style suggestions with non-empty text are applied. A
 *    suggestion that removes a word is skipped, because silent deletion is the
 *    single worst failure this whole project is trying to eliminate and a rule
 *    engine gets no special exemption from that.
 *  - Spans are applied right to left so earlier offsets stay valid.
 *
 * Harper orders spelling suggestions by dictionary proximity, NOT by context.
 * For "shoud" it offers ["shod", "should", "shout"] — the right answer is
 * second. Taking index 0 is therefore a real source of wrong-fix, and measuring
 * that honestly is the point of this variant.
 */
function applyLints(text, lints, picksForText) {
  const edits = [];
  let skipped = 0;
  const ranges = guarded ? protectedRanges(text) : [];
  for (const lint of lints) {
    const kind = String(lint.lint_kind());
    if (guarded && !ALLOWED_KINDS.has(kind)) { skipped++; continue; }
    {
      const sp = lint.span();
      if (guarded && overlapsProtected(ranges, sp.start, sp.end)) { skipped++; continue; }
    }
    const suggestions = lint.suggestions()
      .map((s) => s.get_replacement_text())
      .filter((s) => s !== undefined && s !== null && s.trim() !== ''); // never delete
    if (!suggestions.length) continue;
    const span = lint.span();
    const problem = text.slice(span.start, span.end);
    if (guarded && kind === 'Spelling' && looksLikeName(problem, text, span.start)) {
      skipped++;
      continue;
    }
    // Hybrid: where Harper offered several candidates, the model already chose
    // one from that closed list. Everything else keeps Harper's top suggestion,
    // which is why only 116 of 261 messages ever touch the model.
    let replacement = suggestions[0];
    if (picksForText) {
      const p = picksForText.find((x) => x.start === span.start && x.end === span.end);
      if (p) replacement = p.chosen;
    }
    edits.push({ start: span.start, end: span.end, replacement });
  }
  edits.sort((a, b) => b.start - a.start);
  let out = text;
  let lastStart = Infinity;
  let applied = 0;
  for (const e of edits) {
    if (e.end > lastStart) continue; // overlapping span, skip the later one
    out = out.slice(0, e.start) + e.replacement + out.slice(e.end);
    lastStart = e.start;
    applied++;
  }
  return { text: out, proposed: edits.length + skipped, applied };
}

// ---------------------------------------------------------------- run

const linter = new LocalLinter({ binary: binaryInlined, dialect: Dialect.Indian });
await linter.setup();

// --emit-choices FILE: stop after collecting the ambiguous spellings, so the
// Swift picker can resolve them against the model. --picks FILE: read that
// picker's answers back in. Three stages, because Harper runs in Node and
// FoundationModels only exists in Swift.
const ei = process.argv.indexOf('--emit-choices');
const emitChoices = ei > -1 ? process.argv[ei + 1] : null;
const pi = process.argv.indexOf('--picks');
const picksByID = new Map();
if (pi > -1) {
  for (const p of JSON.parse(readFileSync(process.argv[pi + 1], 'utf8'))) {
    if (!picksByID.has(p.id)) picksByID.set(p.id, []);
    picksByID.get(p.id).push(p);
  }
}

if (emitChoices) {
  const choices = [];
  for (const fx of fixtures) {
    // Offsets must be taken against the SAME string the applier will edit, so
    // the contraction pass runs here too. Emitting against fx.input while
    // applying against the contracted text silently misaligns every pick.
    const ranges0 = protectedRanges(fx.input);
    const source = fixContractions(fx.input, ranges0);
    const ranges = protectedRanges(source);
    for (const lint of await linter.lint(source)) {
      const kind = String(lint.lint_kind());
      if (!ALLOWED_KINDS.has(kind)) continue;
      const span = lint.span();
      if (overlapsProtected(ranges, span.start, span.end)) continue;
      const cands = lint.suggestions()
        .map((s) => s.get_replacement_text())
        .filter((s) => s !== undefined && s !== null && s.trim() !== '');
      if (cands.length < 2) continue; // unambiguous, no model needed
      const word = source.slice(span.start, span.end);
      if (kind === 'Spelling' && looksLikeName(word, source, span.start)) continue;
      choices.push({ id: fx.id, input: source, word, start: span.start, end: span.end, candidates: cands });
    }
  }
  writeFileSync(emitChoices, JSON.stringify(choices, null, 2));
  console.log(`emitted ${choices.length} ambiguous choices from ${new Set(choices.map(c=>c.id)).size} messages`);
  process.exit(0);
}

const records = [];
let totalProposed = 0;
let totalApplied = 0;

for (const fx of fixtures) {
  const t0 = performance.now();
  let output = null;
  let error = null;
  let proposed = 0;
  let applied = 0;
  try {
    // Contractions run BEFORE Harper's own lints, on the original text, so
    // Harper never sees `dont` as an unknown word and never offers `dent`.
    const source = guarded ? fixContractions(fx.input, protectedRanges(fx.input)) : fx.input;
    const lints = await linter.lint(source);
    const r = applyLints(source, lints, picksByID.get(fx.id));
    output = withTerminal ? addTerminal(r.text) : r.text;
    proposed = r.proposed;
    applied = r.applied;
  } catch (e) {
    error = String(e);
  }
  totalProposed += proposed;
  totalApplied += applied;
  records.push({
    candidate: variant,
    fixtureID: fx.id,
    kind: fx.kind,
    input: fx.input,
    reference: fx.reference,
    output,
    error,
    latencyMS: Math.round(performance.now() - t0),
    distinctOutputs: 1, // deterministic by construction — that is the whole point
    variants: null,
    proposedEdits: proposed,
    survivingEdits: applied,
  });
}

mkdirSync(runDir, { recursive: true });
writeFileSync(join(runDir, `raw-${variant}.json`), JSON.stringify(records, null, 2));

const lat = records.map((r) => r.latencyMS).sort((a, b) => a - b);
console.log(
  `${variant}: ${records.length} fixtures, ${totalProposed} lints proposed, ` +
    `${totalApplied} applied, p50 ${lat[Math.floor(lat.length / 2)]}ms, ` +
    `total ${(lat.reduce((a, b) => a + b, 0) / 1000).toFixed(1)}s`,
);
