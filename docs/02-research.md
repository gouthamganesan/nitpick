# Research

Everything below was gathered while scoping this project. Sources at the bottom.

---

## 1. Prior art

### Direct competitors — system-wide, hotkey, local

| Tool | Stack | Trigger | Backends | Gap it leaves |
| --- | --- | --- | --- | --- |
| **[WritingTools](https://github.com/theJayTea/WritingTools)** | Native Swift/SwiftUI on macOS; Python elsewhere | `⌃Space` chord | Ollama, llama.cpp, KoboldCPP, vLLM, MLX, Gemini API | Pure LLM — no deterministic layer, no guard against over-rewriting. Multi-purpose (summarize, tables, chat), so grammar isn't tuned. Documented hotkey conflicts with Spotlight. |
| **[GhostEdit](https://github.com/nareshnavinash/GhostEdit-mac-app)** | macOS, open source | single hotkey | Claude/OpenAI/Gemini APIs, plus local HF models and Harper | Closest in spirit — already pairs Harper with models. Cloud-first by default. |
| **[Grambo](https://gramboapp.com)** | Native macOS, proprietary | `⌘⇧G` | Bundled Llama 3.2 / Qwen 3, offline | Proprietary, paid. Proves the bundled-model UX is viable. |
| **[Qelvora](https://qelvora.app)** | macOS, proprietary | global shortcut + OCR | Ollama | Requires Ollama. Scope creep into OCR. |

**Read:** this space is real but nobody has combined *(a)* a zero-conflict gesture,
*(b)* a deterministic-first pipeline, and *(c)* an explicit anti-over-correction
guard. That's the opening.

### The 800-pound gorilla: Apple's own Writing Tools

macOS has shipped system-wide Proofread since Sequoia. It is free, built in, and
works nearly everywhere you can type. Any pitch for this app has to answer "why
not just use that?" The documented complaints are the answer:

- **No per-change review.** It replaces the whole block; you cannot accept or
  reject individual edits, and in Pages/Keynote you get *no indication at all* of
  what changed.
- **Inconsistent across apps.** Notes and Messages show per-change review; Pages
  and Keynote don't. It doesn't underline detected mistakes in place.
- **It rewrites.** Reports of it altering text and dropping contextual
  information during rewrite — precisely the over-correction failure mode.
- **Requires Apple Intelligence enabled** and Apple Silicon.

So the differentiators are: a smaller and more predictable diff, a visible one,
consistent behaviour in every app, and a gesture that works identically everywhere.

Note the irony worth being honest about: v1's default backend *is* Apple's model.
The value added is the pipeline around it — deterministic pre-pass, tight
instructions, and a verifier — not the weights.

### Deterministic checkers

- **[Harper](https://github.com/Automattic/harper)** (Automattic, Rust, MIT) —
  lints a document in **milliseconds** using **<1/50th of LanguageTool's memory**.
  Catches improper capitalization, misspellings, awkward phrasing, broken
  grammar. Zero network, zero telemetry, no LLM. Distributed as `harper-core`
  (crates.io), `harper-ls` (language server), `harper.js` (WASM), browser and
  editor extensions, and a native macOS app. English-only.
- **LanguageTool** — broader rule coverage and multilingual, but Java, heavy, and
  the good rules are behind the paid tier.

Harper is the obvious first stage. It is fast enough to be free, and it cannot
hallucinate.

**Integration caveat:** Harper has no published C/Swift FFI. Options, in order of
preference — spawn `harper-ls` as a child process and speak LSP over stdio
(clean, no build toolchain in CI, process boundary); build a small Rust
`staticlib` shim over `harper-core` exposing a C ABI and link it into the Swift
binary (fastest, no IPC, but adds Rust to the build); or embed the WASM build
(worst of both). See [`05-decisions.md`](05-decisions.md#q3--how-do-we-embed-harper).

---

## 2. Model landscape

### What the research says about small models and GEC

- A [17-model comparative study of multilingual GEC](https://arxiv.org/pdf/2505.06004)
  (≤9B) found **Gemma 9B best overall**, with **Qwen 2.5 second**, strong on English.
- At the very small end, **0.6B–1.7B models handle "lightweight rewriting"** but
  are meaningfully weaker; Qwen3-0.6B manages basic tasks. Notably, **0.6B models
  show the largest gains from fine-tuning** — relevant, because GEC is a narrow,
  well-datasetted task, which is exactly where a LoRA on a tiny model closes the
  gap with a much larger general model.

### Candidate models

**General instruct models** (can also do phrasing and tone):

| Model | Size (4-bit) | Notes |
| --- | --- | --- |
| Qwen3 1.7B | ~1.0 GB | Best quality/size for this task class. Strong English. |
| Qwen3 4B | ~2.3 GB | Noticeably better phrasing; heavier first-run download. |
| Gemma 3 1B / 4B | ~0.8 / ~2.5 GB | Gemma family benchmarks well on GEC specifically. |
| Llama 3.2 3B | ~1.9 GB | Widely available, proven in similar apps (Grambo). |

**Task-specific seq2seq** — much better *per parameter* at pure GEC:

| Model | Notes |
| --- | --- |
| `grammarly/coedit-large` | FLAN-T5-large fine-tuned for text revision incl. GEC. |
| `pszemraj/flan-t5-large-grammar-synthesis` | Trained on an expanded JFLEG. **GGUF builds exist** for llama.cpp/Ollama — and the author warns to use *higher-precision* quants, since low-bit quantization destroys spelling/grammar accuracy. |

The tradeoff: seq2seq models are smaller and more faithful (they were trained to
edit, not to converse, so they don't "answer" your text), but they cannot do
phrasing judgment or tone, and MLX support is poor. **Recommendation: general
instruct model for the LLM stage, with a T5 GEC model kept in the eval harness as
a quality baseline to beat.**

### Fine-tuning path (post-v1)

- **Apple's adapter toolkit** trains **rank-32 LoRA adapters** compatible with the
  Foundation Models framework. Each adapter is **~160 MB**, delivered via
  Background Assets. Training runs offline on a 32 GB+ Apple Silicon Mac or a
  Linux GPU box. **Critical constraint: an adapter is tied to one specific base
  model version and must be retrained for every macOS model update** — a real
  maintenance burden for an open-source project.
- **MLX LoRA** on Qwen3 1.7B has no such versioning problem — we own the weights.

Datasets: JFLEG, W&I+LOCNESS (BEA-2019), CoNLL-2014, CoEdIT's training mix.

---

## 3. Platform constraints

These are the things that will actually eat the schedule.

### Accessibility & permissions

- The AX API requires the app to be **code-signed** and the **App Sandbox
  disabled**, with the user granting Accessibility access in
  System Settings → Privacy & Security. Sandbox-off effectively means
  **no Mac App Store** — direct distribution only.
- Reading and writing text needs Accessibility; the event tap needs **Input
  Monitoring**. Two separate prompts, both must be handled in onboarding.

### Reading and replacing text

Two mechanisms, and we need both:

1. **AX API** — `AXUIElementCreateSystemWide` → `kAXFocusedUIElement` →
   read `kAXSelectedTextAttribute`, write it back with
   `AXUIElementSetAttributeValue`. Clean and undo-friendly in native Cocoa views.
   **Documented pitfall: setting `kAXSelectedTextAttribute` on a non-text element
   returns no error but silently does nothing** — so success must be verified by
   reading back, never assumed.
2. **Clipboard + synthetic ⌘C/⌘V** via `CGEvent`. Universal fallback, works in
   Electron and web views where AX is unreliable. Costs a pasteboard save/restore
   dance and preserves undo in most apps.

Community consensus is that **combining both** is the only robust approach.

**Also documented: AX calls that error on the main thread can freeze the app.**
All AX work goes on a background queue with a timeout.

### Secure Input — the landmine

macOS **Secure Input** blocks event taps and accessibility text access entirely.
It is a **process-global, reference-counted flag**, so *any* app that turns it on
and fails to turn it off starves every event-tap consumer on the system — this is
a well-known recurring bug with password managers. Consequences:

- The hotkey will not fire in password fields (correct and desirable).
- The hotkey may randomly stop working system-wide because some *other* app
  leaked the flag.

We must poll `IsSecureEventInputEnabled()`, surface it in the menu bar with a
plain-English explanation ("another app is blocking keyboard shortcuts"), and
never let it look like our bug. Espanso and TextExpander both ship docs pages
about this; we should too.

Also: event taps get disabled by the system on timeout
(`kCGEventTapDisabledByTimeout`) and **must be re-enabled by the callback** — a
classic source of "it stopped working after a while".

### Detecting a Right Shift double-tap

- Modifier keys arrive as **`.flagsChanged`**, not `.keyDown`/`.keyUp`.
- Left Shift is keycode **`0x38` (56)**, Right Shift is **`0x3C` (60)** — the
  physical keys *are* distinguishable via the event's keycode, even though
  `CGEventFlags` aggregates them into a single `.maskShift`.
- **Documented pitfall: relying on aggregated flags breaks under simultaneous
  presses**, and a dropped event inverts your toggle state. The recommended fix
  is to consult `CGEventSourceKeyState` for each keycode independently and keep
  explicit press/release state.

### Apple Foundation Models framework

Entry point is `LanguageModelSession`; construct with instructions, call
`respond(to:)`. Available on macOS. The constraints that shape the design:

- **4096-token context per session, hard.** Overflow throws
  `exceededContextWindowSize` — **there is no overflow strategy to select**. We
  must measure input length and refuse/chunk before calling.
- **Guardrails** scan content and throw `guardRailViolation` on anything deemed
  unsafe, with limited developer control. A grammar tool will hit this on
  perfectly ordinary angry emails. Must degrade to Harper-only output, not error.
- **Rate limiting:** one request at a time per session — a second prompt before
  the first completes throws `rateLimited`. Rate limits also apply **on battery**
  and **when backgrounded** — and a menu bar utility is *always* backgrounded.
  This is a genuine risk to the default backend and needs an early spike.
- WWDC26 added multimodal input, server execution through the same API, custom
  skills, and additional model options (Private Cloud Compute, Core AI, MLX).
  **We use only the on-device `SystemLanguageModel`** — the server options are a
  non-goal for this app.

### MLX vs llama.cpp on Apple Silicon

- MLX has **native Swift bindings** and is the natural fit for a Swift app.
- Measured throughput advantage over llama.cpp for **sub-14B models is 20–87%**,
  consistent — though it reportedly degrades past ~40K context, irrelevant here.
- `mlx-community` on Hugging Face hosts thousands of pre-quantized checkpoints,
  so "the model download is the install".
- llama.cpp wins on portability, oversized models, and fine-grained quantization
  control — none of which we need.

**Conclusion: MLX for the bundled backend.** llama.cpp is reachable anyway
through the Ollama backend, so nothing is lost.

### Ollama

- `POST /api/chat` with **`format` set to a JSON Schema** constrains output
  structure — useful for forcing `{"corrected": "..."}` and nothing else.
- **`keep_alive`** controls how long the model stays resident (default 5m). For a
  hotkey tool, a cold load is a multi-second stall, so we set a long `keep_alive`
  and optionally ping on app launch.
- Practical guidance: allow **60s timeout on first request** (model load), 30s
  after.

---

## 4. What this means for the design

1. **Harper first is not an optimization, it's the safety architecture.** It fixes
   the common cases deterministically so the LLM sees less text and has fewer
   excuses to rewrite.
2. **The verifier is mandatory.** Every documented complaint about Apple's
   Writing Tools and every small-model failure mode is "it changed more than I
   asked". A programmatic diff check before applying is the core differentiator.
3. **Both text I/O paths must ship in v1.** AX-only fails in Electron; clipboard-only
   is fragile and slow. Try AX, verify, fall back.
4. **Secure Input and event-tap re-enabling are v1 requirements, not polish.**
   They present as "the app randomly stopped working".
5. **Foundation Models' background rate limiting needs a spike before it's
   locked in as the default.** If a backgrounded menu bar app is throttled,
   the default has to change.

---

## Sources

**Prior art**
- [WritingTools (theJayTea)](https://github.com/theJayTea/WritingTools)
- [GhostEdit (nareshnavinash)](https://github.com/nareshnavinash/GhostEdit-mac-app)
- [Grambo — offline AI writing tools for Mac](https://gramboapp.com/blog/offline-ai-writing-tools)
- [Grambo — best grammar checker for Mac](https://gramboapp.com/blog/best-grammar-checker-for-mac)
- [Qelvora](https://qelvora.app/)
- [Replace Grammarly with open source LLM](https://medium.com/@anchen.li/replace-grammarly-with-open-source-llm-e1751ad6cad2)
- [Apple — Use Writing Tools with Apple Intelligence on Mac](https://support.apple.com/en-us/121582)
- [Apple Community — Writing Tools proofread complaints](https://discussions.apple.com/thread/255968950)
- [Apple Community — viewing suggested changes](https://discussions.apple.com/thread/255925324)
- [Intego — how to use Apple Intelligence Writing Tools](https://www.intego.com/mac-security-blog/how-to-use-apple-intelligence-writing-tools/)

**Harper**
- [Automattic/harper](https://github.com/Automattic/harper/)
- [writewithharper.com](https://writewithharper.com/)
- [harper/COMPARISON.md](https://github.com/Automattic/harper/blob/master/COMPARISON.md)
- [harper-core on crates.io](https://crates.io/crates/harper-core)

**Models**
- [Exploring the Feasibility of Multilingual GEC with a Single LLM up to 9B (arXiv 2505.06004)](https://arxiv.org/pdf/2505.06004)
- [distil labs — benchmarking 12 small language models](https://www.distillabs.ai/blog/we-benchmarked-12-small-language-models-across-8-tasks-to-find-the-best-base-model-for-fine-tuning/)
- [pszemraj/flan-t5-large-grammar-synthesis](https://huggingface.co/pszemraj/flan-t5-large-grammar-synthesis)
- [pszemraj/flan-t5-large-grammar-synthesis-gguf](https://huggingface.co/pszemraj/flan-t5-large-grammar-synthesis-gguf)
- [Grammarly CoEdIT model overview](https://www.geeksforgeeks.org/artificial-intelligence/grammarly-coedit-model-huggingface/)

**Apple Foundation Models**
- [WWDC25 — Meet the Foundation Models framework](https://developer.apple.com/videos/play/wwdc2025/286/)
- [WWDC25 — Deep dive into the Foundation Models framework](https://developer.apple.com/videos/play/wwdc2025/301/)
- [WWDC26 — Bring an LLM provider to the Foundation Models framework](https://developer.apple.com/videos/play/wwdc2026/339/)
- [TN3193 — Managing the on-device model's context window](https://developer.apple.com/documentation/technotes/tn3193-managing-the-on-device-foundation-model-s-context-window)
- [Making the most of Apple Foundation Models: Context Window](https://zats.io/blog/making-the-most-of-apple-foundation-models-context-window/)
- [Putting Apple Foundation Models in a real app](https://drobinin.com/consulting/foundation-models-apple-intelligence/putting-apple-foundation-models-in-a-real-app/)
- [Apple Developer Forums — rate limit in app extensions](https://developer.apple.com/forums/thread/789788)
- [Apple ML Research — Introducing Apple's On-Device and Server Foundation Models](https://machinelearning.apple.com/research/introducing-apple-foundation-models)
- [Apple Intelligence Foundation Language Models (arXiv 2507.13575)](https://arxiv.org/html/2507.13575v2)

**macOS platform**
- [Getting selected text system-wide via the Accessibility API](https://macdevelopers.wordpress.com/2014/02/05/how-to-get-selected-text-and-its-coordinates-from-any-system-wide-application-using-accessibility-api/)
- [Swift/macOS: insert text into other active applications, two ways](https://levelup.gitconnected.com/swift-macos-insert-text-to-other-active-applications-two-ways-9e2d712ae293)
- [Espanso — Secure Input on macOS](https://espanso.org/docs/troubleshooting/secure-input/)
- [TextExpander — Secure Input](https://textexpander.com/secure-input)
- [Keyboard Maestro wiki — Secure Input problem](https://wiki.keyboardmaestro.com/assistance/Secure_Input_Problem)
- [1Password Community — Secure Input blocking other apps' event taps](https://www.1password.community/1password-at-work-58/secure-input-blocking-other-apps-event-taps-25015)
- [CGEventFlags — Apple Developer Documentation](https://developer.apple.com/documentation/coregraphics/cgeventflags)
- [alt-tab-macos KeyboardEvents.swift](https://github.com/lwouis/alt-tab-macos/blob/master/src/logic/events/KeyboardEvents.swift)
- [Distinguishing left/right modifiers in flagsChanged (JA)](https://qiita.com/KlakkApp/items/960523df1539ef5f705a)
- [Magnet — hotkey library with double-tap modifier support](https://github.com/DivineDominion/Magnet)

**Runtimes**
- [MLX vs llama.cpp on Apple Silicon](https://groundy.com/articles/mlx-vs-llamacpp-on-apple-silicon-which-runtime-to-use-for-local-llm-inference/)
- [MLX runs local LLMs faster than llama.cpp — until context hits 40K](https://pub.towardsai.net/apples-mlx-runs-local-llms-3x-faster-than-llama-cpp-until-your-context-hits-40k-715ec441afbb)
- [LocalLLMClient — Swift package for llama.cpp and MLX](https://dev.to/tattn/localllmclient-a-swift-package-for-local-llms-using-llamacpp-and-mlx-1bcp)
- [Ollama API docs](https://github.com/ollama/ollama/blob/main/docs/api.md)
- [Ollama — structured outputs](https://docs.ollama.com/capabilities/structured-outputs)
