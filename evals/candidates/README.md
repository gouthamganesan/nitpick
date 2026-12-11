# Candidate prompts

Every `*.md` file here is a candidate. **The whole file is the instructions
string** — no frontmatter, no headings, no commentary. The baseline is read
from `../../prompt/correction-instructions.md`, so the table always includes
what would ship today.

Two filename prefixes change the output schema (see `Runner.swift`):

| prefix | schema |
|---|---|
| `staged*` | two fields — `scan` then `corrected`, a real chain-of-thought channel |
| `edits*` | `[{wrong, right}]`, applied to the original by `EditApplier` |
| anything else | one field, `corrected` |

## Ours

| file | technique |
|---|---|
| `fewshot.md` | seven worked examples, two of them passthroughs |
| `rulebased.md` | five permitted fixes plus a hard word-count invariant |
| `staged.md` | scans for errors into a checklist before writing the output |
| `conservative-on-ambiguity.md` | baseline plus "never guess an ambiguous word" |
| `edits-structural.md` | emits edits rather than text |

## Third-party, for comparison

`thirdparty-*.md` are the prompts other open-source macOS grammar tools
actually ship, lifted from their repositories so their **approach** can be
scored on the same fixtures as ours. Both are reproduced verbatim except for
model-specific chat scaffolding (Mistral's `<s><<SYS>>` / `[INST]` wrappers),
which the harness supplies itself — the instruction content is unchanged.

- **`thirdparty-autogram.md`** — [autogram](https://github.com/ivanfioravanti/autogram),
  from `scripts/app-mlx.py`. Ships against Mistral-7B-Instruct via MLX, or a
  custom `mistral-grammar-checker` Ollama model.
- **`thirdparty-ghostedit.md`** — [GhostEdit](https://github.com/nareshnavinash/GhostEdit-mac-app),
  the `default` tone preset from `ConfigManager.swift`. GhostEdit defaults to
  Claude in the cloud; local models are optional.

The third project, [TextWarden](https://github.com/PhilipSchmid/textwarden),
has no correction prompt to lift — it delegates grammar and spelling entirely
to Harper and uses Apple Intelligence only for style rewrites. Its grammar
layer is therefore measured by the `harper*` variants in `poc-harper/`, not by
a candidate here.
