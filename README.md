<div align="center">

<img src="assets/banner.svg" alt="Nitpick — double-tap right shift, fix your text" width="100%">

<br><br>

[![macOS 26+](https://img.shields.io/badge/macOS-26%2B-000000?style=flat-square&logo=apple&logoColor=white)](https://www.apple.com/macos/)
[![Swift 6.0](https://img.shields.io/badge/Swift-6.0-F05138?style=flat-square&logo=swift&logoColor=white)](https://swift.org)
[![Foundation Models](https://img.shields.io/badge/Foundation%20Models-on--device-000000?style=flat-square&logo=apple&logoColor=white)](https://developer.apple.com/documentation/foundationmodels)
[![No network](https://img.shields.io/badge/network-none-2EA043?style=flat-square)](#privacy)
[![Dependencies](https://img.shields.io/badge/dependencies-0-2EA043?style=flat-square)](project.yml)
[![License](https://img.shields.io/badge/license-MIT-blue?style=flat-square)](LICENSE)

**Double-tap right shift. Your typos are gone. Nothing left your Mac.**

</div>

## Why

Every fast-typed message carries the same tax: you notice the typo after you send it. The existing fix is a cloud round-trip through someone's API, which means a subscription, a network dependency, and your half-written thoughts sitting on a server.

|  | Before | With Nitpick |
|---|---|---|
| **Fixing a typo** | Select, retype by hand | Double-tap right shift |
| **Where your text goes** | An API endpoint | Nowhere. It stays in RAM on your Mac |
| **Cost** | A subscription | Free |
| **On a plane** | Doesn't work | Works |
| **API key** | Required | None |

Nitpick is an open alternative to Raycast's Quick Fix AI, built on Apple's on-device Foundation Models. The name is the scope: it fixes small errors. **It does not rewrite you.**

### What it's for

**Short text.** Slack messages, work-item comments, clarifying notes, quick replies, commit messages. Typical input is 5 to 25 words.

**Spelling, grammar and punctuation. That's the whole list.** Not tone, not concision, not rephrasing. If a sentence is clumsy but correct, Nitpick leaves it alone, because a tool that quietly improves your writing is a tool you have to proofread.

It is not built for documents or long-form writing, and it will refuse rather than half-correct something long.

## How it works

```mermaid
flowchart TD
    A["Double-tap right shift"] --> B{"Focus is a<br/>text field?"}
    B -- No --> X1["Refuse. Never sends Cmd+A"]
    B -- Yes --> C{"Text already<br/>selected?"}
    C -- Yes --> D["Read it"]
    C -- No --> E["Select all, then read"]
    D --> F["Correct on-device"]
    E --> F
    F --> G{"Anything<br/>changed?"}
    G -- No --> X2["Do nothing"]
    G -- Yes --> H["Paste it back"]
    H --> I["Cmd+Z undoes it"]

    classDef stop fill:#fee,stroke:#c33,color:#900
    classDef good fill:#efe,stroke:#3a3,color:#060
    class X1,X2 stop
    class I good
```

Measured on an M5 MacBook Air: **653ms** end to end when the Accessibility API can read the selection directly, around 1.1s when it has to fall back to the clipboard.

## Requirements

- macOS 26 or later on Apple silicon
- Apple Intelligence enabled (System Settings → Apple Intelligence & Siri). The first enable downloads several GB
- Xcode 26+ and [XcodeGen](https://github.com/yonaskolb/XcodeGen) to build

## Install

```bash
brew install xcodegen
git clone https://github.com/gouthamganesan/nitpick.git
cd nitpick
make identity   # one-time: creates a local signing certificate
make run
```

Then grant Accessibility: click the menu bar icon → Settings → **Ask for permission**.

`make identity` exists for a specific reason. macOS keys the Accessibility grant to bundle id *plus code signature*, and ad-hoc signing changes the signature on every build, so the permission would silently drop every time you rebuild. A fixed self-signed certificate keeps the designated requirement stable.

## Commands

| Command | What it does |
|---|---|
| `make run` | Rebuild and relaunch |
| `make build` | Regenerate the project and build |
| `make identity` | Create the local signing certificate (once per machine) |
| `make check` | Show the signature and designated requirement |
| `make clean` | Remove build output and the generated `.xcodeproj` |

Watch it work:

```bash
/usr/bin/log stream --predicate 'subsystem == "com.gouthamg.nitpick"' --style compact
```

## The safety gate

Nitpick sends Cmd+A when nothing is selected. Cmd+A in Finder selects every file in the window; in Mail's message list it selects every message. A paste on top of that selection would destroy real work.

So before it ever sends Cmd+A, [`FocusInspector`](Sources/Nitpick/FocusInspector.swift) confirms the focused element's `AXRole` is `AXTextField`, `AXTextArea` or `AXComboBox`, or that it exposes a settable `AXValue`. Anything else aborts. The gate is deliberately conservative: a false negative costs you one refused gesture, a false positive costs you your files.

## Architecture

Zero dependencies. 14 Swift files, about 1,100 lines.

| File | Role |
|---|---|
| [`HotkeyMonitor`](Sources/Nitpick/HotkeyMonitor.swift) | Listen-only `CGEventTap` detecting the double-tap |
| [`FocusInspector`](Sources/Nitpick/FocusInspector.swift) | Reads focus via Accessibility. The safety gate |
| [`TextCapture`](Sources/Nitpick/TextCapture.swift) | Capture ladder, pasteboard snapshot and restore |
| [`Corrector`](Sources/Nitpick/Corrector.swift) | The on-device model, via guided generation |
| [`TextReplacer`](Sources/Nitpick/TextReplacer.swift) | Pastes the correction back |
| [`KeyPoster`](Sources/Nitpick/KeyPoster.swift) | Synthetic keystrokes, posted to one process |
| [`ProgressPanel`](Sources/Nitpick/ProgressPanel.swift) | The floating capsule near your cursor |
| [`CorrectionPipeline`](Sources/Nitpick/CorrectionPipeline.swift) | Orchestrates one invocation |
| [`Permissions`](Sources/Nitpick/Permissions.swift) | Accessibility and Apple Intelligence state |
| [`prompt/`](prompt/) | The correction instructions, shared with `evals/` |

## Design notes

<details>
<summary><b>Four decisions that reversed under measurement</b></summary>

Each of these was designed one way, then changed because a test said otherwise. The diagnostic that produced the first three is kept at [`tools/observe-raycast.swift`](tools/observe-raycast.swift).

**Paste instead of writing through Accessibility.** Setting `kAXSelectedTextAttribute` is the tidier path and was the original plan. It also frequently bypasses the host app's undo manager. Nitpick replaces text without asking, so Cmd+Z is the entire safety net, and the recoverable path beats the elegant one.

**Post keystrokes to the pid, not the session.** Session-level synthetic events pass through every other app's event tap on the way to their target, so they can trip someone else's global hotkey or be swallowed by a tap ahead of yours. `CGEvent.postToPid()` avoids both.

**Restore the clipboard right after the copy, not after the paste.** The original design held the user's text on the clipboard across the whole model call, several seconds. Measurement showed the window only needs to be about 190ms.

**A fresh model session per correction.** A long-lived `LanguageModelSession` accumulates its transcript, and the context window is 4096 tokens shared with the response, so it would overflow after a handful of corrections. That is the worst kind of bug: it works fine right up until you have started trusting it.

</details>

<details>
<summary><b>Why the progress indicator is not in the menu bar</b></summary>

It was, originally. During a correction you are looking at your cursor, not at the top of the screen, so the menu bar was simply the wrong surface.

A floating capsule appears next to the text being corrected, positioned from the Accessibility `kAXBoundsForRangeParameterizedAttribute` of the selection and falling back to the mouse when an app doesn't answer that query.

This isn't in tension with replacing text without confirmation. That decision was about not interrupting you *after* the edit lands. Feedback *during* the wait matters more when there's no confirmation step, not less, because nothing else tells you the tool heard you.

</details>

<details>
<summary><b>Privacy, and what it does not protect against</b></summary>

<a name="privacy"></a>

The model runs on your Mac. There is no network code in this repository, no API key, no telemetry, no analytics. Your text is never written to disk and never logged: the logging helper takes lengths, durations and outcomes only, and that rule is documented at the top of [`Log.swift`](Sources/Nitpick/Log.swift) precisely because a clipboard can hold a password.

**What it does not protect against.** When an app doesn't expose its selection through the Accessibility API, Nitpick falls back to a synthetic Cmd+C, and for roughly 190ms your text sits on the general pasteboard where a clipboard history app could record it. This is unavoidable on that path: the copy is performed by the *target app*, so Nitpick cannot mark it transient, because only the author of a pasteboard write can add a type to it. The mitigations are real but partial: prefer the Accessibility read, which never touches the clipboard at all, and keep the window short otherwise. Restores are full-fidelity, preserving every type identifier including `org.nspasteboard.ConcealedType`, so a password manager's auto-clear behaviour survives.

</details>

## Known behaviour

- **Capitalisation is not yet stable across runs** on identical input. Under active work in [`evals/`](evals/)
- **The model sometimes deletes a word it doesn't recognise** and returns a fluent sentence, so nothing looks wrong. Romanised Tamil and similar mixed-script writing is not safe yet. This is the sharpest edge in the tool right now
- **The model will truncate long input**, correcting the first sentence and discarding the rest. Nitpick detects this and refuses rather than letting it through, but it's the reason this is built for short text
- **Input is capped at 4000 characters.** Over the cap it refuses rather than truncating. Under the short-text scope you should never reach it
- **Undo is occasionally two Cmd+Z presses** on the select-all path, where some apps record the selection change as its own undo step
- **Cannot be sandboxed**, so it will never be on the Mac App Store. `CGEventTap` and the Accessibility API both require an unsandboxed process
- **The Accessibility write fallback is not wired up.** There's no reliable way to detect a failed paste without re-reading and comparing

## Evals

The correction prompt is chosen by measurement, not by reading it and nodding. [`evals/`](evals/) holds a Swift harness scoring candidate prompts against **63 fixtures** on four dimensions: unchanged-rate on already-clean input (which catches over-editing, the dominant failure mode), edit distance from a human reference, voice preservation, and refusal rate.

The prompt lives in exactly one file, [`prompt/correction-instructions.md`](prompt/correction-instructions.md), loaded by the app as a bundle resource and read by the harness from the same path. Two copies drift, and then the prompt that shipped is not the one that was scored.

## Credits

Built on [Apple's Foundation Models framework](https://developer.apple.com/documentation/foundationmodels). Modelled on [Raycast](https://raycast.com)'s Quick Fix AI, which is the tool this set out to replace.

Not affiliated with or endorsed by Apple or Raycast. All trademarks belong to their owners.

## License

[MIT](LICENSE) © 2026 Goutham Ganesan
