/**
 * Run an Ollama model over the same fixtures, with the same prompts, so the
 * MODEL is the only thing that changes.
 *
 * That isolation is the point. Comparing "Apple's model with our prompt" to
 * "qwen3 with a different prompt" would tell us nothing about either.
 *
 *   node ollama_correct.mjs <runDir> <model> <candidate.md> <variant> [repeats]
 *
 * Structured output via Ollama's `format` schema, which is the closest
 * equivalent to Apple's guided generation — without it the reply arrives
 * wrapped in "Here is the corrected text:" and pollutes every metric.
 */

import { readFileSync, writeFileSync, readdirSync, mkdirSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';

const here = dirname(fileURLToPath(import.meta.url));
const [, , runDir, model, promptPath, variant, repeatsArg] = process.argv;
if (!variant) {
  console.error('usage: node ollama_correct.mjs <runDir> <model> <prompt.md> <variant> [repeats]');
  process.exit(1);
}
const repeats = Number(repeatsArg ?? 2);

const instructions = readFileSync(join(here, promptPath), 'utf8').trim();
const fixturesDir = join(here, '..', 'fixtures');
const fixtures = readdirSync(fixturesDir).filter((f) => f.endsWith('.json')).sort()
  .flatMap((f) => JSON.parse(readFileSync(join(fixturesDir, f), 'utf8')));

const SCHEMA = {
  type: 'object',
  properties: { corrected: { type: 'string' } },
  required: ['corrected'],
};

async function correct(text) {
  const res = await fetch('http://localhost:11434/api/chat', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({
      model,
      messages: [
        { role: 'system', content: instructions },
        { role: 'user', content: text },
      ],
      // qwen3 reasons by default, which triples latency for a task that needs
      // none of it. Disabled explicitly rather than hoped away.
      think: false,
      format: SCHEMA,
      stream: false,
      options: { temperature: 0.1, num_predict: 512 },
    }),
  });
  if (!res.ok) throw new Error(`${res.status} ${await res.text()}`);
  const j = await res.json();
  return JSON.parse(j.message.content).corrected;
}

const records = [];
const started = Date.now();
let done = 0;

for (const fx of fixtures) {
  const seen = [];
  let first = null;
  let err = null;
  let latency = 0;
  for (let a = 0; a < repeats; a++) {
    const t0 = performance.now();
    try {
      const out = await correct(fx.input);
      if (!seen.includes(out)) seen.push(out);
      if (a === 0) { first = out; latency = Math.round(performance.now() - t0); }
    } catch (e) {
      if (a === 0) { err = String(e); latency = Math.round(performance.now() - t0); }
      if (!seen.includes('<error>')) seen.push('<error>');
    }
  }
  records.push({
    candidate: variant, fixtureID: fx.id, kind: fx.kind,
    input: fx.input, reference: fx.reference,
    output: first, error: err, latencyMS: latency,
    distinctOutputs: Math.max(1, seen.length),
    variants: seen.length > 1 ? seen : null,
  });

  if (++done % 40 === 0) {
    const per = (Date.now() - started) / done / 1000;
    const left = Math.round((fixtures.length - done) * per);
    process.stderr.write(
      `  ${done}/${fixtures.length}  ${per.toFixed(2)}s/msg  ~${Math.floor(left / 60)}m${left % 60}s left\n`);
  }
}

mkdirSync(runDir, { recursive: true });
writeFileSync(join(runDir, `raw-${variant}.json`), JSON.stringify(records, null, 2));
const lat = records.map((r) => r.latencyMS).sort((a, b) => a - b);
const unstable = records.filter((r) => r.distinctOutputs > 1).length;
console.log(
  `${variant} (${model}): ${records.length} fixtures, p50 ${lat[Math.floor(lat.length / 2)]}ms, `
  + `p90 ${lat[Math.floor(lat.length * 0.9)]}ms, ${unstable} unstable, `
  + `total ${((Date.now() - started) / 1000 / 60).toFixed(1)}min`);
