# evals/ — what this workstream is for

You are working in a separate session from the one building the app. Read this whole file before doing anything.

---

## The app, in three lines

**Nitpick** is a macOS menu bar app. Double-tap right shift, and whatever text is selected gets its spelling, grammar and punctuation fixed in place. It runs entirely on-device through Apple's Foundation Models framework, so there is no network call, no API key, and no cost per run.

The full product spec is at `../PRD.md`. Read it once. You do not need to understand the event tap or the Accessibility plumbing; you need to understand what the correction is supposed to do and what it must never do.

---

## Your two goals, equally weighted

**1. Find the best correction prompt for how Goutham actually writes.**

**2. Teach Goutham what evals are.**

The second is not a side effect of the first. He asked for it explicitly. A finished eval harness that leaves him unable to explain what an eval is has failed half the job.

---

## How to teach this one

Goutham is a Principal PM, not primarily an engineer. He engages with technical work at the architecture and decision level and is explicit that he wants **mentality and trade-offs, not tutorials**. His global instructions say to skip beginner explanations and engage at peer level.

That still holds here. "Teach me evals" does not mean write him a beginner's guide. It means:

- Explain **why** a scoring function beats reading twenty outputs and forming an impression, in terms of what goes wrong without one
- Show him the moment where a number disagreed with his intuition, because that is where the concept actually lands
- Name the failure modes of evals themselves: overfitting to the test set, a metric that rewards the wrong thing, fixtures that do not resemble reality
- Connect it back to product work. He runs AI adoption for a PM and design team, so "how do you know the new prompt is better" is a question he will be asked by other people

Explain as you go, inside the work. Do not stop the work to deliver a lecture, and do not save the explanation for a summary at the end.

---

## The constraints you are working inside

**The model is fixed.** Apple's on-device Foundation Model, roughly 3B parameters. You cannot swap in a bigger model to make the numbers look better. The whole point is finding what this specific model does well.

**4096 tokens of context, shared between prompt and response.** A correction roughly doubles token count, so the app caps input at 4000 characters. Your fixtures should live well inside that, with a few deliberately near the boundary.

**English only.** Non-English tokens must pass through untouched. Goutham writes in English but occasionally drops in romanised Tamil words. Those must survive uncorrected. Worth a fixture or two.

**The model has safety guardrails and sometimes refuses innocuous text.** This is a known trait, not a bug you can prompt away entirely. Measure the refusal rate; do not pretend it is zero.

**Latency matters but is not your problem.** Do not optimise the prompt for speed at the cost of quality. Note it if a candidate is dramatically slower.

---

## The prompt is one file, shared with the app

The correction prompt lives in a single file used by both the shipping app and this harness. **Do not fork it into an evals-only copy.** Two copies drift, and then the prompt that was tested is not the prompt that ships. If the app session has not created that file yet, create it here and tell them where it is.

Candidate prompts you are testing are variants held in this directory. Only the winner gets written back to the shared file.

---

## What to build

A Swift package executable in this directory. Swift is not a preference, it is the only way to reach `FoundationModels`; there is no Python binding.

This works today on this machine and is a verified starting point:

```swift
import Foundation
import FoundationModels

if #available(macOS 26.0, *) {
    let model = SystemLanguageModel.default
    switch model.availability {
    case .available: print("ready")
    case .unavailable(let reason): print("unavailable: \(reason)")
    @unknown default: break
    }
}
```

Run a single-file script with `swift file.swift` while prototyping. Graduate to a package once there is more than one file.

Use **guided generation** with a `@Generable` result struct rather than free-form string output. A raw string response tends to arrive wrapped in "Here is the corrected text:", which pollutes every metric you compute. Pin temperature low so runs are comparable.

Structure roughly: fixtures in, candidate prompts in, one run per pair, scores out to a table you can diff between runs. Keep raw outputs on disk so a surprising score can be inspected rather than guessed at.

---

## Scoring

Grammar correction scores unusually objectively, which is exactly why it is a good first eval to learn on. Four dimensions:

**Unchanged-rate on already-clean input.** Feed it text with nothing wrong. It should come back byte-identical. This catches over-editing, which is the dominant failure mode and the one that will make Goutham stop trusting the tool. Weight it heavily.

**Edit distance from a human-corrected reference.** Catches under-editing. Needs Goutham to write the reference corrections, which is unavoidable and is itself part of learning what an eval costs.

**Voice preservation.** Flag any word changed that was not an error. A correction that swaps "got" for "received" is a failure even though the output is grammatical.

**Refusal rate.** Track it. It is a real product problem, not noise.

Do not average these into one number without saying what the weights are and why. An unweighted average hides the fact that over-editing matters more than a slightly-off comma.

---

## Fixtures

**From his real writing.** Slack messages, PRD drafts, LinkedIn posts, commit messages. Ask him for them. Invented test data produces a prompt that is excellent at invented sentences and mediocre at his.

Aim for 40 to 60 pairs. Include: text with real typos, text that is already clean, text with markdown and code and URLs and @mentions that must survive, text with romanised Tamil, text near the 4000-character cap, and text with deliberate stylistic choices that a naive corrector would "fix".

**Never put a real secret, password, or private message in a fixture.** These files go into a public repo eventually.

---

## Done when

Two candidate prompts can be compared with a number, the winner is written to the shared prompt file, and Goutham can explain to someone else what an eval is and why he now trusts the prompt more than he did.

Report the number that surprised you. That one is worth more than the leaderboard.

---

## Stay in your lane

Work inside `evals/`. Do not edit the app source; another session owns it. The one exception is the shared prompt file, and if you change it, say so clearly so the other session knows.

Tracked in Plane as **BUILD-58**, in the Nitpick module of the BUILD project.
