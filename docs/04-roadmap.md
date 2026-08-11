# Roadmap

Milestones are ordered by **risk retired per unit of work**, not by user-visible
progress. The two things that can sink this project are (a) the gesture being
unreliable and (b) Foundation Models being throttled for a background app. Both
get answered in M0, before any product code is written.

---

## M0 — De-risking spikes

Throwaway code. The only deliverable is answers.

### Spike 1 — Right Shift double-tap *(1–2 days)*
Bare `CGEventTap`, log every candidate gesture. Then **type normally for a full
day** with it running and count false positives and misses.

- **Pass:** zero false triggers during an hour of ordinary typing; ≥95% detection
  on deliberate taps.
- **Fail →** widen the window, or fall back to double-tap `⌘` / a chord.

### Spike 2 — Foundation Models in a background agent *(1–2 days)*  ← **highest risk**
An `LSUIElement` app that hits `LanguageModelSession` on a timer. Measure
`rateLimited` frequency **backgrounded** and **on battery** — the two conditions
the docs say trigger throttling, and both are permanently true for a menu bar app.
Also measure cold vs warm latency and whether `prewarm()` helps.

- **Pass:** no throttling at realistic usage (a few corrections a minute).
- **Fail →** **MLX becomes the default backend** and Foundation Models becomes an
  option. This changes the minimum OS from 26 back to 14 and is worth knowing on
  day two rather than month two.

### Spike 3 — Text read/write across real apps *(2–3 days)*
AX read, AX write, clipboard read, clipboard write — in Safari, Chrome, Slack,
Mail, Notes, Messages, VS Code, Notion, Pages. Build a compatibility matrix.

- **Answers:** which strategy is primary; **does `⌘Z` still work after each**;
  where the AX silent-no-op bites.

### Spike 4 — Harper embedding *(1–2 days)*
Try both: a Rust `staticlib` with a C shim over `harper-core`, and spawning
`harper-ls` over stdio. Measure latency, binary size, and build friction.

- **Answers:** [Q3](05-decisions.md#q3--how-do-we-embed-harper).

**Exit criteria:** default backend confirmed, primary text strategy confirmed,
gesture confirmed, Harper integration chosen.

---

## M1 — Vertical slice

The thinnest thing that actually corrects text. **Not shippable, but usable daily
by one person** — dogfooding starts here and never stops.

- Menu bar app skeleton, `LSUIElement`, permission requests.
- TriggerEngine with the M0 detector, tap re-enable on timeout, Secure Input monitor.
- TextBridge, both strategies with the M0-determined ordering.
- Pipeline **without** Harper: guard → LLM → verifier → apply.
- The winning M0 backend only.
- Hardcoded prompt, no settings.

**Done when:** the author uses it for a week and it doesn't get in the way.

---

## M2 — The hybrid pipeline

Where the quality differentiation actually lands.

- Harper stage, with a curated list of auto-apply lint classes.
- Ambiguous lints passed to the LLM as hints.
- Verifier fully implemented (all seven checks).
- Harper-only fallback on every LLM failure path: guardrail violation, rate
  limit, timeout, verifier rejection.
- **Eval harness** — JFLEG + BEA-2019 + the hand-built zero-change corpus. Wire
  it into CI.
- Tune the prompt against the harness. Establish a baseline against
  `flan-t5-large-grammar-synthesis`.

**Done when:** zero-change rate on already-correct text **≥95%**, and GLEU is at
least competitive with the T5 baseline.

---

## M3 — All three backends

The learning goal from the original brief — implement all three properly.

- `CorrectionBackend` protocol finalized; the two non-default backends built out.
- **MLX:** model download UX with progress, resume, checksum, and a model picker.
  Eval 4-bit vs 8-bit — low-bit quantization hurts spelling accuracy
  disproportionately.
- **Ollama:** discovery via `/api/tags`, model list in settings, `keep_alive`
  tuning, launch-time ping.
- Automatic fallback chain: preferred backend → next available → Harper-only.
- Eval harness runs **all three**; publish the comparison table in the repo.

**Done when:** all three pass eval, and switching backends needs no restart.

---

## M4 — Polish and release

- Settings UI: backend, model, gesture, sensitivity, deny list, launch at login.
- Onboarding with per-permission verification.
- Revert-last-correction in the menu; visible-diff panel if dogfooding says it's needed.
- Secure Input and missing-permission states explained in plain language.
- Developer ID signing, notarization, stapling; DMG; Homebrew cask; Sparkle updates.
- README with a demo GIF, docs site, and an honest comparison to Apple's Writing Tools.

**Done when:** a stranger can install it and get a correct correction without
reading anything.

---

## Post-v1 — candidates, not commitments

| Idea | Note |
| --- | --- |
| **Fine-tuned adapter** | LoRA on Qwen3 1.7B (JFLEG / W&I+LOCNESS / CoEdIT). Small models gain the most from fine-tuning and GEC is a narrow task — this is the highest-leverage quality win available. |
| **Apple adapter toolkit** | Rank-32 LoRA, ~160MB, Background Assets delivery. **Must be retrained for every base model version** — a heavy maintenance load for an open-source project. Do this only if the MLX adapter proves its worth first. |
| **Tone transformation** | Casual/formal as a *separate* gesture. Deliberately excluded from v1 — see [Q1](05-decisions.md#q1--is-tone-transformation-in-scope). |
| **Diff panel** | Show what changed before applying. Directly addresses the loudest complaint about Apple's Writing Tools. |
| **Personal dictionary** | Names, jargon, project nouns that must never be "corrected". |
| **Learn-from-revert** | If the user reverts a correction, remember not to make it again. |
| **Explain mode** | Hold the second tap → *why* it changed. Genuinely valuable for the ESL user, who is the primary user. |
