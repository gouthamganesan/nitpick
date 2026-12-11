<div align="center">

<img src="docs/banner.png" alt="Nitpick — double-tap right shift, typos fixed in place on your Mac" width="100%">

<br><br>

[![macOS 26+](https://img.shields.io/badge/macOS-26%2B-000000?style=flat-square&logo=apple&logoColor=white)](https://www.apple.com/macos/)
[![Swift 6.0](https://img.shields.io/badge/Swift-6.0-F05138?style=flat-square&logo=swift&logoColor=white)](https://swift.org)
[![Tests](https://img.shields.io/badge/tests-30%20passing-2EA043?style=flat-square)](Tests/)
[![No network](https://img.shields.io/badge/network-none-2EA043?style=flat-square)](#privacy)
[![Dependencies](https://img.shields.io/badge/dependencies-0-2EA043?style=flat-square)](project.yml)
[![License](https://img.shields.io/badge/license-MIT-blue?style=flat-square)](LICENSE)

**Double-tap right shift. Your typos are gone in about three milliseconds. Nothing left your Mac.**

</div>

## Why

Every fast-typed message carries the same tax: you notice the typo after you send it. The usual fix is a cloud round-trip through someone's API, which means a subscription, a network dependency, and your half-written thoughts sitting on a server.

|  | Before | With Nitpick |
|---|---|---|
| **Fixing a typo** | Select, retype by hand | Double-tap right shift |
| **Where your text goes** | An API endpoint | Nowhere. It stays in RAM on your Mac |
| **Time** | However long you take | ~3ms |
| **Cost** | A subscription | Free |
| **On a plane** | Doesn't work | Works |

### What it's for

**Short text.** Slack messages, work-item comments, clarifying notes, quick replies, commit messages. Typical input is 5 to 25 words.

**Spelling, grammar and punctuation. That's the whole list.** Not tone, not concision, not rephrasing. If a sentence is clumsy but correct, Nitpick leaves it alone, because a tool that quietly improves your writing is a tool you have to proofread.

## How it works

**There is no language model in the correction path.** That is the entire design, and it was arrived at by measurement rather than taste.

```mermaid
flowchart TD
    A["Double-tap right shift"] --> B{"Focus is a<br/>text field?"}
    B -- No --> X1["Refuse. Never sends Cmd+A"]
    B -- Yes --> C["Read the selection"]
    C --> D["Deterministic rules<br/>contractions"]
    D --> E["macOS spell + grammar check"]
    E --> F["Guards reject unsafe edits"]
    F --> G["Substitute over ranges only"]
    G --> H["Terminal punctuation"]
    H --> I["Paste back. Cmd+Z undoes it"]

    classDef stop fill:#fee,stroke:#c33,color:#900
    classDef good fill:#efe,stroke:#3a3,color:#060
    class X1 stop
    class I good
```

Nothing in that chain writes prose. It only substitutes over ranges a checker identified, which means **deleting a word or truncating a paragraph are not failures to guard against, they are impossible to express.**

### Measured

Against 261 fixtures of short messages:

| approach | exact matches | damaged | clean text kept | time |
|---|---|---|---|---|
| Best LLM prompt of five tested | 58 | — | 88% | 594ms |
| Deterministic rules alone | 91 | 0 | 42/42 | 0.06ms |
| **Rules + macOS checker + guards** | **157** | **0** | **42/42** | **~3ms** |

The surprise worth sitting with: five substantially different prompts landed within 0.07 of each other, and two prompts lifted from other shipping macOS grammar tools scored *below* ours. Prompt engineering was never the lever.

**The guards are the feature, not the dictionary.** Run raw, the same checker mangles `@arvind` into `@around`, `tl;dr` into `their`, and your colleagues' names into strangers'. Everything good here is in what it declines to touch.

## Requirements

- macOS 26 or later on Apple silicon
- Xcode 26+ and [XcodeGen](https://github.com/yonaskolb/XcodeGen)

Apple Intelligence is **not** required. It was, in an earlier design, and removing that dependency made the tool faster and more accurate at once.

## Install

```bash
brew install xcodegen
git clone https://github.com/gouthamganesan/nitpick.git
cd nitpick
make identity   # one-time: creates a local signing certificate
make install    # builds Release and copies to /Applications
```

Then grant Accessibility: click the menu bar icon → Settings → **Ask for permission**.

`make identity` exists for a specific reason. macOS keys the Accessibility grant to bundle id *plus code signature*, and ad-hoc signing changes the signature on every build, so the permission would silently drop every time you rebuilt. A fixed self-signed certificate keeps the designated requirement stable.

## Commands

| Command | What it does |
|---|---|
| `make run` | Rebuild and relaunch from the build directory |
| `make install` | Build Release and install to `/Applications` |
| `make test` | Run the test suite |
| `make icon` | Rebuild `AppIcon.icns` from `assets/icon.svg` |
| `make identity` | Create the local signing certificate (once per machine) |
| `make check` | Show the signature and designated requirement |
| `docs/banner/render.sh` | Rebuild `docs/banner.png` from its HTML source (needs Chrome) |

Watch it work:

```bash
/usr/bin/log stream --predicate 'subsystem == "com.gouthamg.nitpick"' --style compact
```

## The safety gate

Nitpick sends Cmd+A when nothing is selected. Cmd+A in Finder selects every file in the window; in Mail's message list it selects every message. A paste on top of that would destroy real work.

So before it ever sends Cmd+A, [`FocusInspector`](Sources/Nitpick/FocusInspector.swift) confirms the focused element's `AXRole` is `AXTextField`, `AXTextArea` or `AXComboBox`, or that it exposes a settable `AXValue`. Anything else aborts. The gate is deliberately conservative: a false negative costs you one refused gesture, a false positive costs you your files.

## Architecture

Zero dependencies. 20 Swift files, about 2,250 lines, plus 30 tests.

| File | Role |
|---|---|
| [`HotkeyMonitor`](Sources/Nitpick/HotkeyMonitor.swift) | Listen-only `CGEventTap` detecting the double-tap |
| [`FocusInspector`](Sources/Nitpick/FocusInspector.swift) | Reads focus via Accessibility. The safety gate |
| [`TextCapture`](Sources/Nitpick/TextCapture.swift) | Capture ladder, pasteboard snapshot and restore |
| [`TextRules`](Sources/Nitpick/TextRules.swift) | Contractions, terminal punctuation, protected spans |
| [`SpellDetector`](Sources/Nitpick/SpellDetector.swift) | The macOS checker, and every guard around it |
| [`TextReplacer`](Sources/Nitpick/TextReplacer.swift) | Pastes the correction back |
| [`KeyPoster`](Sources/Nitpick/KeyPoster.swift) | Synthetic keystrokes, posted to one process |
| [`ProgressPanel`](Sources/Nitpick/ProgressPanel.swift) | Floating capsule and the thumbs |
| [`FeedbackStore`](Sources/Nitpick/FeedbackStore.swift) | Append-only JSONL of corrections you rate |
| [`CorrectionPipeline`](Sources/Nitpick/CorrectionPipeline.swift) | Orchestrates one invocation |

## Design notes

<details>
<summary><b>Five decisions that reversed under measurement</b></summary>

Each was designed one way, then changed because a test disagreed. The throwaway diagnostic behind the first three is at [`tools/observe-raycast.swift`](tools/observe-raycast.swift).

**Paste instead of writing through Accessibility.** Setting `kAXSelectedTextAttribute` is tidier and was the original plan. It also frequently bypasses the host app's undo manager. Nitpick replaces text without asking, so Cmd+Z is the entire safety net, and the recoverable path beats the elegant one.

**Post keystrokes to the pid, not the session.** Session-level synthetic events pass through every other app's event tap on the way to their target, so they can trip someone else's global hotkey or be swallowed by a tap ahead of yours.

**Restore the clipboard right after the copy, not after the paste.** The original design held your text on the clipboard across the whole correction. Measurement showed the window only needs to be about 190ms.

**Remove the language model entirely.** It started as "send text to an LLM, paste back what it returns". That design deleted words and silently truncated long input. Replacing it with detect-then-substitute made the tool 200x faster *and* almost three times more accurate. The model was never earning its place.

**Turn off automatic language identification.** `NSSpellChecker.automaticallyIdentifiesLanguages` defaults on and overrides the language you set, so short British-English messages get read as American. It was corrupting already-correct text: `prioritise` → `priorities`, `Favouring` → `Savouring`. Two of those are different words, not spelling variants.

</details>

<details>
<summary><b>Why the progress indicator is not in the menu bar</b></summary>

It was, originally. During a correction you are looking at your cursor, not the top of the screen, so the menu bar was simply the wrong surface.

A floating capsule appears next to the text being corrected, positioned from the Accessibility `kAXBoundsForRangeParameterizedAttribute` of the selection and falling back to the mouse when an app doesn't answer that query. After a correction lands it offers a thumbs up and thumbs down for four seconds, cancelled the instant you type.

</details>

<details>
<summary><b>Privacy, and what it does not protect against</b></summary>

<a name="privacy"></a>

There is no network code in this repository, no API key, no telemetry, no analytics. Your text is never logged: the logging helper takes lengths, durations and outcomes only, and that rule is documented at the top of [`Log.swift`](Sources/Nitpick/Log.swift) precisely because a clipboard can hold a password.

**Feedback capture is the one exception, and it is opt-in per item.** Nothing is written to disk unless you click a thumb. No automatic capture, no sampling, no recording the un-rated cases "for balance". The click is the consent. Settings shows the file, the count, and a button to delete the lot.

**What it does not protect against.** When an app doesn't expose its selection through the Accessibility API, Nitpick falls back to a synthetic Cmd+C, and for roughly 190ms your text sits on the general pasteboard where a clipboard history app could record it. This is unavoidable on that path: the copy is performed by the *target app*, so Nitpick cannot mark it transient, because only the author of a pasteboard write can add a type to it. Restores are full-fidelity, preserving `org.nspasteboard.ConcealedType` so a password manager's auto-clear behaviour survives.

</details>

## Known behaviour

- **It catches less than a cloud model would**, and that is the trade. It picks the wrong word 5% of the time rather than 11%, and touches already-correct words 1% of the time rather than 5%
- **Day and month names get capitalised.** `friday` becomes `Friday`. Correct, but it looks like an over-edit until you notice
- **Undo is occasionally two Cmd+Z presses** on the select-all path, where some apps record the selection change as its own undo step
- **Cannot be sandboxed**, so it will never be on the Mac App Store. `CGEventTap` and the Accessibility API both require an unsandboxed process
- **Changing the bundle identifier resets the Accessibility grant**, because macOS keys it to bundle id plus signature
- **The menu and Settings still report Apple Intelligence status**, left over from the model-based design. Corrections never use it, so "Still downloading" there changes nothing

## Evals

The architecture was chosen by measurement, not argument. [`evals/`](evals/) holds a Swift harness scoring approaches against **261 fixtures** on unchanged-rate for clean input, edit distance from a human reference, word deletion, and refusal rate.

The fixtures are synthetic, which is a real limitation: a tool tuned on invented sentences is good at invented sentences. The thumbs in the app exist to replace them with real ones.

## Credits

Modelled on [Raycast](https://raycast.com)'s Quick Fix AI, which is the tool this set out to replace. Built on [`NSSpellChecker`](https://developer.apple.com/documentation/appkit/nsspellchecker), which has been in macOS the whole time.

The banner pairs a generated keycap photograph with type and marks laid out in HTML; both live in [`docs/banner/`](docs/banner/). The Apple, Swift and Xcode marks come from [Simple Icons](https://simpleicons.org).

Not affiliated with or endorsed by Apple or Raycast. All trademarks belong to their owners.

## License

[MIT](LICENSE) © 2026 Goutham Ganesan
