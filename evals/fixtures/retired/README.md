# Retired fixtures

The loader only reads `fixtures/*.json`, so nothing in here is scored. Files are
kept rather than deleted because a retired fixture is a record of a decision.

## 04-non-english.json — retired 2026-08-16

These fixtures had reference corrections that **preserved** romanised Tamil
(`da`, `machan`, `seri`) verbatim. They were written from the PRD's original
requirement that unrecognised words pass through untouched.

Goutham removed that requirement, and then pointed out the real problem: the
answer key encoded the requirement it was supposed to be testing. A candidate
prompt containing "leave any word you do not recognise exactly as written" was
always going to win a set whose references were written to reward exactly that.
The 93% vs 86% result from run `2026-08-16T05-47-15Z` is void for this reason.

**This is the central failure mode of eval design.** A test set is a set of
claims about what correct looks like. If you write the claims to match the
answer you already prefer, the eval will confirm it, and the number will feel
more objective than the opinion it came from — which makes it worse than having
no number at all.

The tool is for Goutham's professional English writing. Tanglish preservation is
not a requirement he has, so these are not measuring anything he wants.

**What is still worth keeping from this**: deleting a word is content deletion
regardless of which language it was in, and the app session classified that as a
correctness bug. That concern now lives in the `wrong-fix` and over-edit metrics,
which are language-agnostic, rather than in a category that only fires on Tamil.

## 06-long.json — retired 2026-08-16

Two fixtures of 1,964 and 3,700 characters. Retired when Goutham scoped the
product: this tool is for messages, clarifying notes and comments on work items,
not documents. Typical input is 5 to 25 words.

`long-01` was the fixture that broke the previous scorer — the model returned
126 characters from a 1,964-character input, and that single catastrophe pulled
a *mean* residual across 44 fixtures into double digits, which silently zeroed
the 30% weight it was supposed to carry.

The truncation bug is real and reproduced identically across all three
candidates, so it is worth the app session knowing about. It is simply no
longer this eval's job to measure it, because nobody is going to select 1,900
characters and double-tap shift.
