# Nitpick — PRD (MVP)

**Double-tap right shift, and whatever text you're looking at gets its spelling, grammar and punctuation fixed in place.** Entirely on-device via Apple's Foundation Models framework. No network, no API key, no subscription, works on a plane.

A free local-AI replacement for Raycast's Quick Fix AI, which is the tool this is modelled on and intended to displace.

The name is honest about scope. It fixes small errors, it does not rewrite you.

**Scope narrowed 2026-08-16, and it cuts deeper than it looks.** Nitpick is for **short text**: Slack messages to the team, Plane work-item comments, clarifying notes, quick replies, commit messages. Typical input is 5 to 25 words. It is explicitly not for documents or long-form writing.

And the task is **spelling, grammar and punctuation only**. "Light clarity" is gone, because that is precisely the licence that lets a 3B model rewrite a sentence it was asked to correct. The reason to use a model at all rather than mechanical rules is forward-looking, keeping the on-device substrate available for later work, not because the MVP needs judgment.

Target: **10 out of 10 errors fixed.** Measured at 6 in 10 as of 2026-08-16, though against a deliberately adversarial fixture set including 1,900-character documents, so the real distribution should score much higher.

> The repo folder is still `double-tap`. That rename happens last, after the first push, so it doesn't break paths mid-build. Everything else already says Nitpick.

---

## 1. Decisions locked

| Decision | Choice |
|---|---|
| Name | Nitpick. Bundle id becomes `com.gouthamg.nitpick` at the rename step. |
| Replace flow | Fire-and-forget. Text is swapped in place, no confirmation. Recovery is Cmd+Z. |
| Write-back | **Paste first, AX write only as fallback.** Reversed after review, see below. |
| Edit scope | **Spelling, grammar and punctuation only.** Never rephrases, never changes vocabulary, register, or voice. |
| Input shape | Short text, 5 to 25 words. Messages, comments, notes. Not documents. |
| Empty selection | Select-all **only** if the Accessibility API confirms the focused element is an editable text field. Otherwise abort. |
| Progress feedback | **Floating panel near the caret**, not the menu bar. Added after review. |
| Clipboard | Captured text marked `org.nspasteboard.TransientType` so it never enters clipboard history. Restored at full fidelity ~190ms after capture. |
| Synthetic keys | Posted to the focused pid via `CGEvent.postToPid()`, not to the session. |
| App surface | Menu bar item plus a Settings window. |
| Language | English only. Non-English tokens are *intended* to pass through untouched, but this is unproven and currently failing, see The prompt below. |
| Trigger | Double-tap right shift, 300ms window. Raycast's binding gets disabled by you. |
| Distribution | Open source, but **private until v1 is built and tested**. |

### Two decisions that reversed during review

**Write-back is paste-first because undo is the entire safety net.** The first draft preferred setting `kAXSelectedTextAttribute` and fell back to pasting, on the grounds that it avoids the clipboard and is cleaner. That was backwards. AX writes frequently bypass the host app's undo manager, so the clean path can leave you with no way back from a bad correction. A paste registers as a normal undoable edit almost everywhere. In a fire-and-forget design, the path that preserves Cmd+Z beats the path that is technically tidier.

**Progress belongs next to your cursor.** The first draft used the menu bar icon as the only feedback. During a correction you are looking at your text, not the top of the screen, so that surface was simply wrong. This does not contradict fire-and-forget: that decision was about not asking you to confirm *after* the edit lands. A spinner *during* the wait is something a fire-and-forget design needs more, not less, because nothing else tells you the tool heard you.

---

## 2. The pipeline

One invocation runs these steps. Each has a failure exit that leaves your text untouched, and Cmd+Z gets you back if you dislike a correction that did land.

```mermaid
flowchart TD
    A["Double-tap right shift"] --> B{"Accessibility<br/>permission?"}
    B -- No --> X1["Warn in menu bar"]
    B -- Yes --> C{"Apple Intelligence<br/>available?"}
    C -- No --> X2["Warn in menu bar"]
    C -- Yes --> HUD["Show spinner near the caret"]
    HUD --> D["Read focused element via AX API"]
    D --> E{"Text already<br/>selected?"}
    E -- Yes --> H["Capture the selection"]
    E -- No --> F{"Is focus an editable<br/>text field?"}
    F -- No --> X3["Explain in the panel.<br/>This is the safety gate."]
    F -- Yes --> G["Send Cmd+A"]
    G --> H
    H --> RS["Restore pasteboard immediately"]
    RS --> I{"Empty or<br/>whitespace?"}
    I -- Yes --> X4["Silent no-op"]
    I -- No --> J{"Over 4000<br/>characters?"}
    J -- Yes --> X5["Explain in the panel"]
    J -- No --> L["Correct on-device"]
    L --> M{"Refused<br/>or errored?"}
    M -- Yes --> X6["Explain in the panel"]
    M -- No --> N{"Identical<br/>to input?"}
    N -- Yes --> X7["Silent no-op"]
    N -- No --> O["Paste the correction"]
    O --> P["Restore pasteboard again"]
    P --> Q["Dismiss the panel"]

    classDef abort fill:#fee,stroke:#c33,color:#900
    classDef win fill:#efe,stroke:#3a3,color:#060
    class X1,X2,X3,X4,X5,X6,X7 abort
    class Q win
```

The same run as a timeline, which is where the clipboard handling makes sense:

```mermaid
sequenceDiagram
    participant U as You
    participant NP as Nitpick
    participant App as Target app
    participant M as On-device model

    U->>NP: double-tap right shift
    NP-->>U: spinner appears near the caret
    NP->>App: read AXSelectedText
    alt App supports AX text
        App-->>NP: the selected text
    else Electron or web app
        NP->>NP: snapshot pasteboard
        NP->>App: Cmd+C, posted to pid
        App-->>NP: text via pasteboard
        Note over NP: marked transient, so<br/>clipboard history skips it
        NP->>NP: restore after ~190ms, not later
    end
    NP->>M: correct this
    Note over M: fully on-device.<br/>no network, no cost.<br/>a second or two.
    M-->>NP: corrected text
    NP->>App: Cmd+V to pid, one undoable edit
    Note over NP,App: wait ~150ms so the<br/>app finishes reading
    NP->>NP: restore pasteboard again
    NP-->>U: panel dismisses
```

**The restore-immediately step is confirmed by measurement**, not inferred. See the Raycast findings below. It shrinks the window where your text sits on the clipboard from seconds down to milliseconds.

### The four hard parts

**Capture is unreliable across app types.** Native AppKit apps expose `kAXSelectedTextAttribute` and can be read cleanly. Electron and web apps mostly do not, so we fall back to a synthetic Cmd+C and read the pasteboard, using `NSPasteboard.changeCount` to tell whether the copy actually produced anything.

**Select-all is the dangerous branch.** Blind Cmd+A in Finder selects files; in Mail's message list it selects emails. Before ever sending Cmd+A we verify the focused element's `AXRole` is one of `AXTextField`, `AXTextArea`, or `AXComboBox`, or that it exposes a settable `AXValue`. Anything else is a hard abort. Raycast visibly does send Cmd+A in the no-selection case, so this branch is required, but our gate is deliberately more conservative than theirs.

**Clipboard hygiene is three rules, and one of them turned out to be impossible.** The first draft of this section said the captured text would be marked `org.nspasteboard.TransientType` so clipboard history apps skip it. **That cannot be done on the capture side.** A synthetic Cmd+C makes the *target app* write the pasteboard, and we cannot add a type to a write we did not perform. Only the pasteboard's author can mark it. So the 190ms window where the user's text is on the clipboard is genuinely exposed to a clipboard manager, and the mitigations are the ones that actually work: prefer the Accessibility read, which never touches the clipboard at all, and keep the window short when we cannot. We do mark our own writes, which is the corrected text at paste time and every restore. Second, the restore rewrites every type identifier on every item verbatim, so a password manager's `org.nspasteboard.ConcealedType` survives the round trip; a naive string-only restore silently strips that marker, and *that* is the real leak, not the milliseconds the value sits in our process. The restore itself carries our own marker so history tools can ignore it too. Third, pasteboard contents never enter a log at any level, and no test fixture ever contains a real secret. Items backed by lazy data providers cannot be snapshotted faithfully, so those degrade to best-effort.

**Synthetic keystrokes go to the pid, not the session.** `CGEvent.postToPid()` sends Cmd+A, Cmd+C and Cmd+V straight to the focused process. Events posted at session or HID level pass through every other app's event taps on the way, so they can trigger someone else's global hotkey or be swallowed by a tap ahead of ours. Posting to the pid avoids both. `FocusInspector` already looks up the focused app, so the pid is free.

**The on-device model has a 4096-token context window** shared between prompt and response, so input is hard-capped at 4000 characters. Under the narrowed scope this is a guard rail rather than a headline constraint: a 25-word message is nowhere near it, and the cap now exists to stop a stray Cmd+A in a large document, not to shape everyday use.

**It also does not protect against the truncation bug**, which is the more important point. See the failure modes table.

### What Raycast actually does, measured

Resolved 2026-08-16 with `tools/observe-raycast.swift`. Four findings, three of which change the design.

**Raycast does use the general pasteboard, and it marks the captured value transient.** The capture shows up carrying `org.nspasteboard.TransientType` and `org.nspasteboard.source`, which is the convention telling clipboard history apps not to record a value. **We copy this.** It is a better answer to the clipboard-privacy problem than anything in the first draft, because your text never enters clipboard history in the first place rather than being cleaned up afterwards.

**It restores about 190ms after the capture, not after the paste.** Measured twice, 194ms and 190ms, against an AI call that runs for seconds. The revised sequence is confirmed. Raycast also tags its restore with a private `com.raycast.RestoredType`, presumably so its own clipboard history ignores the write. **We do the same** with our own type identifier.

**No Cmd+C, Cmd+A or Cmd+V ever reached the event tap**, despite the clipboard demonstrably changing and the select-all highlight being visible on screen. A listen-only session tap sees events posted to the session or HID level, so the strong inference is that Raycast posts its synthetic keystrokes with `CGEvent.postToPid()`, straight to the focused process. Worth stating the limit precisely: this is evidence about what a session tap can see, not proof that no keystroke was sent.

**We should post to the pid too**, and this is the finding that matters most. Events sent directly to the target process do not pass through other apps' event taps, so they cannot accidentally trigger someone else's global hotkey, and they cannot be swallowed by an unrelated tap ahead of us in the chain. It needs the focused app's pid, which `FocusInspector` already has to look up.

**Unexplained:** trial one showed two extra restore-marked writes before the capture, about 400ms apart. Trial two was clean. Possibly Raycast clipboard-history housekeeping unrelated to the trigger. Not worth chasing, noted so nobody assumes the trace was fully understood.

Two useful side measurements. His natural double-tap runs 121ms and 137ms between first and second key-down, so the 300ms default window is comfortable and could tighten to 250ms. And Raycast takes about 730ms from gesture to capture before the model even starts, which is a latency budget we should beat rather than match.

---

## 3. Architecture

Swift 6, SwiftUI for the Settings scene, AppKit for everything else. Not sandboxed, because `CGEventTap` and the Accessibility API both require it. Seven modules:

```mermaid
flowchart LR
    subgraph OS["macOS system frameworks"]
        direction TB
        ET["CGEventTap"]
        AX["Accessibility API"]
        PB["NSPasteboard"]
        FM["FoundationModels"]
    end

    subgraph APP["Nitpick"]
        direction TB
        HM["HotkeyMonitor<br/>detects the gesture"]
        FI["FocusInspector<br/>the safety gate"]
        TC["TextCapture<br/>AX then clipboard"]
        CO["Corrector<br/>owns the session"]
        TR["TextReplacer<br/>paste, AX fallback"]
        PH["ProgressPanel<br/>spinner at the caret"]
        SC["StatusController<br/>menu bar and settings"]
    end

    ET ==> HM
    HM ==> FI
    FI ==> TC
    TC ==> CO
    CO ==> TR

    FI <--> AX
    TC <--> AX
    TC <--> PB
    CO <--> FM
    TR --> PB
    TR --> AX
    PH --> AX

    HM -.-> PH
    CO -.-> PH
    TR -.-> PH
    HM -.-> SC
    CO -.-> SC
```

Thick arrows are the happy path, one invocation left to right. Dotted arrows are status reporting.

**`HotkeyMonitor`** — a passive `CGEventTap` at `.cgSessionEventTap` listening for `.flagsChanged`. It must be listen-only so it never swallows a real shift press. Tracks right shift (keycode 60) transitions and fires when two occur inside the tap window with no intervening keystroke. Re-enables itself if macOS disables it under load.

**`FocusInspector`** — wraps `AXUIElementCreateSystemWide` and the focused-element traversal. Answers two questions: what text is selected, and is this element safe to select-all in. The safety gate for the entire feature.

**`TextCapture`** — the AX-then-clipboard capture ladder. Posts Cmd+A and Cmd+C to the focused pid, marks the captured value transient, and restores the snapshot at full fidelity ~190ms later.

**`Corrector`** — owns a long-lived `LanguageModelSession`. Checks `SystemLanguageModel.default.availability` at launch and before each run. Uses **guided generation** with a `@Generable` result struct rather than free-form text, because a raw string response tends to arrive wrapped in "Here is the corrected text:". Temperature pinned low. Calls `prewarm()` at launch.

**`TextReplacer`** — Cmd+V posted to the focused pid as the primary path, AX write only where paste demonstrably fails.

**`ProgressPanel`** — a borderless non-activating `NSPanel` at `.statusBar` level with `ignoresMouseEvents`, positioned from the AX `kAXBoundsForRangeParameterizedAttribute` of the current selection, falling back to mouse location. Spinner while working, a one-line reason on failure, auto-dismiss.

**`StatusController`** — menu bar icon, the menu, and the Settings window.

### The prompt

The system instructions are the actual product. They live in exactly one file, `prompt/correction-instructions.md`, shared by the app and `evals/`. **`Corrector` loads it as a bundle resource rather than embedding the text**, so the prompt that ships is byte-identical to the prompt that was tested. Current contents:

> Correct spelling, grammar, punctuation and capitalisation. Fix genuinely awkward phrasing. Do not change vocabulary, tone, register or meaning. Do not add or remove content. Preserve formatting, line breaks, markdown, code, URLs, @mentions and emoji exactly. Return only the corrected text.

**This is a starting point, not a spec.** It gets chosen by the eval suite, not by reading it and nodding.

**The quoted text above is the shipping file as of now, and it is already out of date with the scope.** "Fix genuinely awkward phrasing" is exactly the clause the narrowing removes, since it is what gives a 3B model licence to rewrite rather than correct. A prompt bakeoff against a 200-fixture short-message dataset is choosing the replacement, and `prompt/correction-instructions.md` is owned by that workstream while it runs. This file is quoted rather than edited so the two never silently disagree.

One implementation note carried forward: one candidate uses a **two-field `@Generable` struct**, with a `scan` field declared before `corrected` as a chain-of-thought channel, since guided generation fills fields in declaration order. If it wins, `Corrector` needs the struct change and not just new prompt text.

An earlier draft ended with "Leave any word you do not recognise exactly as written." Removed 2026-08-16 on Goutham's call, as over-constraining for a 3B model. The eval suite keeps the old wording as a candidate so the cost of removing it becomes a number rather than a guess.

**Known unresolved: the model deletes words it does not recognise.** The evals session measured it dropping "da" from a test sentence *while the protective clause was still present*, so this is a model behaviour rather than a prompt gap. It violates "do not add or remove content" regardless of language, which makes it a correctness bug, not only a Tanglish problem. Tracked against BUILD-51 and BUILD-58.

---

## 4. Evals

A separate workstream in `evals/`, run in its own Claude session. It has two goals of equal weight: **find the best correction prompt for how Goutham actually writes**, and **teach him what evals are**. The second is half the point, not a side effect.

An eval is a fixed test set plus a scoring function, so you can say "prompt B beats prompt A by twelve points" instead of "B feels better". Grammar correction scores unusually objectively, which makes it a good first one to learn on:

- **Unchanged-rate on already-clean input** catches over-editing, the dominant failure mode
- **Edit distance from a human-corrected reference** catches under-editing
- **Voice preservation** flags any word changed that was not actually an error
- **Refusal rate** tracks the guardrail problem

Fixtures come from real writing, Slack messages and PRD drafts and LinkedIn posts. Invented test data produces a prompt that is good at invented sentences.

Briefing for that session lives at `evals/goal.md`.

---

## 5. Failure modes

Every one of these leaves your original text intact. All of them now surface in the floating panel rather than only as a beep, because a beep leaves you guessing which of eight things went wrong.

| Condition | Behaviour |
|---|---|
| Accessibility permission missing | Menu bar warning badge, Settings opens the right System Settings pane. |
| Apple Intelligence off | Panel says so, Settings deep-links to the pane. See below. |
| Device ineligible | Panel says so, Settings explains it is a hardware limit. |
| No selection and focus is not a text field | Panel explains the gate. |
| Selection is empty or whitespace | Silent no-op. |
| Input over 4000 characters | Panel reports the length. |
| Model guardrail refusal | Panel says refused, text untouched, logged so the trigger can be inspected. |
| **Model truncates the input** | Caught and refused. See below. |
| Model returns identical text | Silent no-op, skip the replace entirely. |
| Paste fails | Pasteboard restored, panel reports it. |
| Event tap disabled by the system | Auto re-enable, log it. |

**Turning Apple Intelligence on:** System Settings, Apple Intelligence & Siri, toggle it on. First enable downloads several GB and takes a while. **No API can do this for an app**, so the most Nitpick can do is deep-link to that pane and tell you what to press. Verified on this machine 2026-08-16: it was off, and after enabling, `SystemLanguageModel.default` reports available across 23 locales.

Guardrail refusals on innocuous text are a **known characteristic of the on-device model** and the most likely source of confusing behaviour in daily use. The eval suite tracks the rate; the adapter roadmap item is the real fix.

### Two measured model failures that are not the prompt's fault

Both reproduced identically across every candidate prompt tested, so neither is fixable by wording.

**Silent truncation.** A 1,964-character input came back as 126 characters: it corrected the first sentence and discarded the rest. The output was fluent, so nothing looked wrong, and it sits well under the 4,000 character cap, which is why the cap is no defence. **This one is now guarded in `Corrector`**: if the correction is under 60% of the input length and at least 12 characters shorter, it is refused outright and the text is left alone. Losing a paragraph silently is the single worst thing this tool could do, and a loud refusal beats it every time.

**Silent deletion.** Given "The clause you told me to remove is wining - arguable." it returned "The clause you told me to remove is arguable." One word gone, result perfectly fluent. This is the same behaviour as the "da" deletion behind BUILD-60, and it matters far more now that short text is the whole product, since one dropped word out of twelve is a much larger share of the meaning.

**Deliberately not guarded.** Any length heuristic tight enough to catch a one-word drop also fires on legitimate corrections that merge or remove words, such as collapsing a doubled "the". Catching it belongs to the prompt and the eval suite, not to a length check pretending it can tell the difference. Guarding it badly would trade a rare silent failure for a frequent false refusal.

---

## 6. Settings window

One window with sections:

- Trigger: which key, tap window in milliseconds, enable/disable
- Instructions: the editable correction prompt, with a reset-to-default button
- Permissions: Accessibility and Apple Intelligence status, with fix buttons
- General: launch at login via `SMAppService`, max input length, panel position preference

---

## 7. Non-goals for MVP

No tone or rewrite modes. No edit history or diff view. No per-app rules. No custom vocabulary. No streaming replacement. No iOS companion. No cloud fallback. No Mac App Store build, which is structurally impossible for an app that needs an event tap.

### Roadmap, tracked in Plane as Someday

**More editing modes.** Change tone, rephrase for clarity, make more concise. The design problem is choosing a mode without adding friction: the gesture has to stay a gesture, because the moment it needs a menu it stops being faster than opening a chat window, which is the entire reason this exists.

**A task-specific model.** The general on-device model is a compromise here: the 4096-token window forces the character cap, and its guardrails are tuned for open-ended chat rather than grammar correction. Apple ships an adapter training toolkit, so a LoRA fine-tuned on correction pairs is a real path, not a wish, and it ships inside the app bundle through the same API. Blocked on the eval suite, because there is no way to know an adapter is better without a scoring function.

---

## 8. Build plan

```mermaid
flowchart LR
    O["0. Observe Raycast<br/>BUILD-56<br/>DONE"] --> C["3. Capture<br/>BUILD-50<br/>riskiest"]
    S["1. Skeleton<br/>BUILD-48"] --> T["2. Trigger<br/>BUILD-49"]
    T --> C
    T --> M["4. Correct<br/>BUILD-51"]
    E["Evals<br/>BUILD-58"] --> M
    C --> R["5. Replace<br/>BUILD-52<br/>usable here"]
    M --> R
    R --> H["6. Progress panel<br/>BUILD-57"]
    H --> P["7. Polish<br/>BUILD-53"]
    P --> N["8. Rename and publish<br/>BUILD-59"]

    classDef hard fill:#fff4e5,stroke:#d97706,color:#7c2d12
    classDef done fill:#efe,stroke:#3a3,color:#060
    classDef first fill:#e5f0ff,stroke:#2563eb,color:#1e3a8a
    class C,M hard
    class R done
    class O,E first
```

**BUILD-56 is done.** It ran first and unblocked capture, and it changed three decisions for the cost of one throwaway script. Cheapest hour in the project so far. The tool is kept at `tools/observe-raycast.swift` so the trace is reproducible.

**Evals run in parallel in another session** and gate BUILD-51's definition of done. That item is finished when the prompt passes the suite, not when a handful of sentences look right, because "looks right" is exactly the judgement an eval exists to replace.

The app becomes genuinely usable at step 5, which is where dogfooding starts and where the prompt starts getting real feedback.

### Dev-loop gotcha

There is **no code signing identity** on this machine. Ad-hoc signing changes the binary hash on every build, and macOS keys Accessibility permission to bundle ID plus signature, so the permission silently drops each rebuild. Fix is a self-signed code signing certificate in Keychain, created once and used for all local builds. Handled in BUILD-48 so the dev loop doesn't fight us for the rest of the project.

Same mechanism bites once more at BUILD-59, when the bundle id changes to `com.gouthamg.nitpick`. Expect to re-grant Accessibility once after that.
