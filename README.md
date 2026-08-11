# double-tap

Fix your English anywhere on macOS by tapping **Right Shift twice**.

Select text in any app — Slack, Mail, Notes, a browser textarea — double-tap Right Shift,
and the selection is replaced with a corrected version. Spelling, grammar, awkward
phrasing, and the error classes non-native speakers hit most (articles, prepositions,
tense). No cloud, no account, no subscription. Everything runs on your Mac.

> **Status: planning.** No code yet. This repo currently holds the design.
> Start with [`docs/01-product.md`](docs/01-product.md).

## The shape of it

```
Right Shift ×2
     ↓
grab selection (Accessibility API, clipboard fallback)
     ↓
Harper — deterministic Rust linter, ~1ms, zero hallucination risk
     ↓
local LLM — phrasing + agreement + ESL errors Harper can't reach
     ↓
verifier — reject the model if it rewrote instead of corrected
     ↓
replace selection in place (⌘Z still undoes it)
```

Three interchangeable model backends, chosen at runtime:

| Backend | Setup cost | Notes |
| --- | --- | --- |
| **Apple Foundation Models** *(default)* | none | Ships with macOS 26. Free, instant, 4096-token ceiling. |
| **Bundled MLX** | ~1GB download | Any Apple Silicon Mac. Full control of the model. |
| **Ollama** | user installs it | Power users who already run their own models. |

## Docs

| | |
| --- | --- |
| [`docs/01-product.md`](docs/01-product.md) | What it does, who it's for, what it refuses to do |
| [`docs/02-research.md`](docs/02-research.md) | Prior art, model landscape, platform constraints — with sources |
| [`docs/03-architecture.md`](docs/03-architecture.md) | Technical design, module by module |
| [`docs/04-roadmap.md`](docs/04-roadmap.md) | Milestones from spike to notarized release |
| [`docs/05-decisions.md`](docs/05-decisions.md) | Decisions made, and the questions still open |

## License

MIT — see [LICENSE](LICENSE).
