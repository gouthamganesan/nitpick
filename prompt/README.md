# The shared correction prompt

`correction-instructions.md` is the system instructions string passed to
`LanguageModelSession`. It is the **only** copy. Both the shipping app and
`evals/` read this file. Do not fork it.

- The app should load it as a bundle resource (or `#embed` it), not paste it inline.
- `evals/` reads it directly from disk as the baseline candidate.

## How it changes

It changes when the eval suite says a candidate beats it, and not otherwise.
Candidates under test live in `evals/candidates/` and only the winner is
written back here.

Current contents are the PRD's draft intent, minus the sentence "Leave any word
you do not recognise exactly as written." Goutham removed that clause on
2026-08-16 on the grounds that it over-constrains a 3B model. The old wording is
retained as an eval candidate at `evals/candidates/keeps-unknown-words.md` so
the cost of removing it gets measured rather than assumed — the clause was the
only thing protecting romanised Tamil from being deleted.

It has **not** won an eval yet. As of the first run it is the baseline, and it
is already known to strip trailing periods from clean text.
