# Decisions & open questions

## Decided

| # | Decision | Rationale |
| --- | --- | --- |
| D1 | **Trigger is a Right Shift double-tap** | No chord to memorize, no conflict with app or system shortcuts. Right Shift is almost never pressed alone by touch typists. Alternate gestures configurable; not the default. |
| D2 | **In-place replacement, no confirmation panel** | The gesture has to be cheaper than the typo. A diff panel is a post-v1 option, not the default path. |
| D3 | **One correction pass, four dimensions** | Spelling + grammar + phrasing + non-native error classes, all in a single action. Not four selectable modes — mode-picking is friction and users forget which mode is active. |
| D4 | **Tone is preserved, not transformed** | Register is part of the author's voice. Tone is only touched when internally inconsistent. See [Q1](#q1--is-tone-transformation-in-scope). |
| D5 | **Harper first, LLM second** | ~1ms, zero hallucination risk, <1/50th of LanguageTool's memory. Fixes the common cases deterministically so the LLM has less text to be creative with. It's the safety floor, not an optimization. |
| D6 | **A verifier gates every LLM output** | The failure mode that kills these tools is over-correction. A programmatic diff check, with Harper-only as the fallback, is the core differentiator. |
| D7 | **Apple Foundation Models is the default backend; macOS 26+** | Zero download, zero setup, free. Contingent on [Spike 2](04-roadmap.md#spike-2--foundation-models-in-a-background-agent-1-2-days). |
| D8 | **All three backends behind one protocol** | Explicit goal: learn Foundation Models, MLX, and Ollama. Also the honest engineering answer — Apple's model has a 4096-token ceiling and guardrails that will refuse ordinary text. |
| D9 | **MLX over llama.cpp for the bundled backend** | Native Swift bindings; 20–87% faster for sub-14B models on Apple Silicon. llama.cpp remains reachable via Ollama anyway. |
| D10 | **Polished open-source, MIT** | Signed, notarized, Homebrew, Sparkle. |
| D11 | **Non-sandboxed, direct distribution** | The AX API requires the sandbox off. That rules out the App Store. Accepted. |
| D12 | **Both text I/O strategies ship in v1** | AX-only fails in Electron and web views — Slack, VS Code, Notion, every browser textarea. Clipboard-only is fragile. Try AX, verify by read-back, fall back. |
| D13 | **English only** | Harper is English-only and the target error classes are English-specific. |
| D14 | **No network path for text, ever** | Not a setting that defaults to off — code that doesn't exist. |

---

## Open questions

### Q1 — Is tone transformation in scope?

You asked for tone presets in the first round, then said "not four modes — all
four should be validated or corrected". Those pull in different directions:
spelling, grammar, phrasing, and ESL errors compose into one pass, but tone
doesn't — "make this formal" needs a target, and a single gesture can't supply one.

**Assumption taken in these docs:** the single pass **preserves** tone and only
corrects it when internally inconsistent. Tone *transformation* is deferred to
post-v1 as a separate gesture.

**Recommendation:** keep it deferred. Casual→formal is a rewrite, and rewrites are
what the verifier exists to prevent. Mixing both behaviours into one gesture would
mean the guard has to be loose, which loses the do-no-harm guarantee.

**Confirm or correct this** — it's the one place I filled in a gap.

### Q2 — What happens when there's no selection?

Options: do nothing (predictable, sometimes annoying); correct the sentence around
the caret; correct the whole paragraph.

**Recommendation:** correct the **current sentence** when there's no selection. It
is the common case while typing, and the blast radius stays small.

### Q3 — How do we embed Harper?

Harper publishes `harper-core` (Rust crate), `harper-ls` (language server),
and a WASM build — **no C or Swift FFI**.

- **A. Rust `staticlib` + C shim** — fastest, no IPC, single binary. Adds Rust to
  the build and to CI.
- **B. Spawn `harper-ls`, speak LSP over stdio** — no Rust toolchain needed, clean
  process boundary, crash isolation. Costs a child process and JSON-RPC latency.
- **C. WASM** — portable, slowest, worst fit for a native app.

**Recommendation:** prototype both A and B in [Spike 4](04-roadmap.md#spike-4--harper-embedding-1-2-days).
Lean A if the latency gap is real, since Harper's whole value is being
imperceptibly fast.

### Q4 — Does the visible diff belong in v1 after all?

D2 says no. But the loudest complaint about Apple's Writing Tools is precisely
that *you can't see what it changed* — and in some apps it gives no indication at
all. If the verifier does its job the diffs will be tiny, so maybe silence is fine.

**Recommendation:** ship M1 without it, dogfood for two weeks, and decide from
lived experience. A cheap middle option: a brief non-interactive overlay showing
the changed words, which vanishes on its own.

### Q5 — What's the max selection length?

Foundation Models has a **hard 4096-token context** with no overflow strategy, so
long input must be refused or chunked. Chunking hurts quality (the model loses
cross-sentence context) and complicates replacement.

**Recommendation:** cap at ~1500 characters in v1 and show *"selection too long"*
in the menu bar. Revisit once the MLX backend exists, since it has no such ceiling.

### Q6 — Do we ever ship a bundled model inside the `.app`?

Download-on-first-run keeps the app small but means the MLX backend doesn't work
offline until it has been online once.

**Recommendation:** download on first run. With Foundation Models as the default,
the MLX path is only reached deliberately, so a download prompt is acceptable there.

### Q7 — Telemetry?

Even anonymous usage counts conflict with the privacy pitch.

**Recommendation:** none. For the eval corpus, use **explicit opt-in local
logging** of verifier-rejected corrections, stored on disk, never transmitted,
with a "review and clear" button.

### Q8 — Naming inside the codebase

The repo is `double-tap`; the gesture is Right Shift ×2. If the gesture ends up
configurable (or Spike 1 fails and we move to `⌘⌘` or a chord), the name outlives
the mechanism. Worth deciding whether the product name is about the gesture or
becomes its own word.

---

## Assumptions I'm carrying

Flagging these so they can be corrected rather than silently inherited:

1. **Apple Silicon only.** Intel isn't targeted — MLX won't run and the
   Foundation Models framework isn't available.
2. **You have a Mac on macOS 26 with Apple Intelligence enabled** for dogfooding
   the default backend.
3. **~1.5s p95 is acceptable.** If you actually want sub-500ms, that pushes toward
   a small fine-tuned task-specific model and away from a general instruct model.
4. **Rich text isn't preserved.** Corrections apply as plain text; bold/italic
   inside a selection will be lost on the clipboard path. Acceptable for v1.
