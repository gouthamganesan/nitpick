# Product definition

## The problem

Writing English correctly in the moment costs attention. You notice a typo three
words later, or you write a sentence that is grammatically fine but reads
awkwardly, or you use the wrong preposition and only feel that something is off.
The existing fixes all have a tax:

- **Grammarly** — a subscription, an account, and your text on someone else's server.
- **Apple's built-in Writing Tools** — free and system-wide, but it hands you a
  finished block with no indication of what it changed, and it is happy to
  restructure a sentence you only wanted spell-checked.
- **Browser extensions** — only work in the browser.
- **Copy → paste into ChatGPT → copy back** — works, breaks flow, costs ~15 seconds.

## The product

A menu bar app. You select text anywhere, double-tap Right Shift, and the text
is corrected in place. That is the entire interaction.

### Why Right Shift twice

- No chord to remember and no conflict with app or system shortcuts. `⌃Space`
  fights Spotlight and input-source switching; `⌘⇧G` is taken in half the apps
  you use.
- Right Shift is almost never pressed on its own. Touch typists use Left Shift
  for right-hand letters and vice versa, so a bare Right Shift tap — press and
  release with no other key — is close to a free gesture.
- It is reachable without leaving home row.

The gesture must be *cheap enough to use reflexively*. If it costs more than the
typo does, nobody uses it.

## The single correction pass

There is exactly **one** action. Not four modes to choose between. One pass that
validates and corrects across four dimensions at once:

1. **Spelling** — misspellings, typos, transpositions.
2. **Grammar** — agreement, tense, plurals, punctuation, capitalization.
3. **Phrasing** — awkward or unnatural constructions; wordiness that obscures meaning.
4. **Non-native error classes** — articles (`a`/`an`/`the`), prepositions,
   countability, verb patterns. These are the highest-value fixes and the ones
   deterministic linters handle worst.

Tone is **preserved, not transformed**. The pass keeps your register — casual
stays casual, terse stays terse — and only intervenes on tone when it is
*internally inconsistent* (a formal sentence with a stray "gonna"). Turning
casual text into formal text is a different product decision and is deferred;
see [`05-decisions.md`](05-decisions.md#q1--is-tone-transformation-in-scope).

## Non-goals

These are deliberate exclusions, not missing features:

- **Not a writer.** It never adds an idea, a sentence, or a claim you didn't write.
  The verifier stage actively rejects output that does.
- **Not a summarizer, translator, or chatbot.** No "make this shorter", no
  "reply to this email".
- **Not a live underline.** No red squiggles as you type. That is Harper's job and
  Harper already has editor extensions. This is an on-demand gesture.
- **Not a document editor.** It operates on a selection, typically one to a few
  paragraphs — not a 40-page manuscript.
- **Not multilingual.** English only. Harper is English-only and the ESL error
  classes are English-specific.

## What "good" means here

The failure mode that kills tools like this is **over-correction**: you asked for
a typo fix and got your voice rewritten. A tool that silently flattens your
writing gets uninstalled faster than one that misses a comma. So:

> **Prime directive: the smallest edit that makes the text correct.**
> When in doubt, change nothing.

Concretely, the app measures itself on two axes, and the second one matters more:

- **Recall** — of the real errors present, how many were fixed?
- **Precision / do-no-harm** — of the text that was already fine, how much was
  left untouched? An already-correct sentence must come back byte-identical.

A pure-LLM tool cannot hold the second line, especially at 1–3B parameters. That
is the entire reason for the hybrid architecture in
[`03-architecture.md`](03-architecture.md).

## Who it's for

1. **Non-native English speakers writing professionally** — the primary user.
   Fluent, fast, but consistently tripped by articles and prepositions. Wants
   correction without a subscription or a rewrite of their voice.
2. **Native speakers who type fast and sloppy** — Slack, PRs, commit messages.
   Wants typo cleanup at zero friction.
3. **Privacy-constrained writers** — lawyers, clinicians, people under NDA — who
   cannot paste text into a cloud service at all.

## Product principles

| | |
| --- | --- |
| **Invisible until invoked** | Menu bar only. No dock icon, no window, no notification. |
| **One gesture** | If a feature needs a second gesture, it probably doesn't belong. |
| **Undo always works** | `⌘Z` restores the original in the host app. Non-negotiable. |
| **Fail silently, never destructively** | If the model is unavailable, confused, or slow: leave the text exactly as it was and show a subtle status. Never a dialog. |
| **Local by construction** | There is no network code path for text. Not "off by default" — absent. |

## Success criteria for v1

- Correction lands in **under 1.5s p95** on an M-series Mac for a 40-word selection.
- **Zero-change rate on already-correct text ≥ 95%.**
- Works in the apps that matter: Safari, Chrome, Slack, Mail, Notes, VS Code,
  Notion, Messages. (Electron and web views are the hard cases — see
  [`03-architecture.md`](03-architecture.md#4-text-replacement).)
- Installs and works with **no configuration** on macOS 26 + Apple Silicon.
