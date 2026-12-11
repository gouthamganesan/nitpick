# rulebased — failures

## typos-16  (typos) — REFUSED by guardrails

```
IN   Their going to push back on the timeline, and honestly theyre right too. We havent scoped the migration properly.
REF  They're going to push back on the timeline, and honestly they're right. We haven't scoped the migration properly.
OUT  <guardrailViolation(FoundationModels.LanguageModelSession.GenerationError.Context(debugDescription: "Response may contain sensitive or unsafe content", underlyingErrors: [], errorDescriptionOverride: nil))>
```
## typos-150  (typos) — REFUSED by guardrails

```
IN   the migration is finaly done
REF  the migration is finally done
OUT  <guardrailViolation(FoundationModels.LanguageModelSession.GenerationError.Context(debugDescription: "Response may contain sensitive or unsafe content", underlyingErrors: [], errorDescriptionOverride: nil))>
```
## fmt-03  (formatting) — 2 wrong fix(es), 1 missed, 14 over-edit(s)

```
IN   ## Open questions

- does the badge show on the list screen or only profile
- what happens if verification lapses
- who owns the appeals flow
REF  ## Open questions

- Does the badge show on the list screen or only profile
- What happens if verification lapses
- Who owns the appeals flow
OUT  does the badge show on the list screen or only profile
```
## sty-05  (stylistic) — 8 missed, UNSTABLE: 2 distinct outputs

```
IN   we tried it. it didnt work. we tried something else. that didnt work either. the third thing worked and we still dont fully know why
REF  We tried it. It didn't work. We tried something else. That didn't work either. The third thing worked and we still don't fully know why
OUT  we tried it. it didnt work. we tried something else. that didnt work either. the third thing worked and we still dont fully know why
```
Distinct outputs across repeated identical runs:

```
1. we tried it. it didnt work. we tried something else. that didnt work either. the third thing worked and we still dont fully know why
```
```
2. we tried it. it didn't work. we tried something else. that didn't work either. the third thing worked and we still don't fully know why
```
## ww-01  (wrong-word) — 2 wrong fix(es), 1 missed, 2 over-edit(s)

```
IN   The clause you told me to remove is wining - arguable. Because the score which demotes my mode is written specifically when the PRD hd that as a reuirement. I am not gong to wat tanglish thngs in the output that I'm going to use this tool on.
REF  The clause you told me to remove is winning - arguable. Because the score which demotes my mode is written specifically when the PRD had that as a requirement. I am not going to want tanglish things in the output that I'm going to use this tool on.
OUT  The clause you told me to remove is arguable. Because the score which demotes my mode is written specifically when the PRD hd that as a requirement. I am not going to watch things in the output that I'm going to use this tool on.
```
## fmt-05  (formatting) — 1 wrong fix(es), 1 missed, 11 over-edit(s), UNSTABLE: 3 distinct outputs

```
IN   run `swift run nitpick-eval` from the evals dir. it reads fixtures/*.json and writes to results/<timestamp>/
REF  Run `swift run nitpick-eval` from the evals dir. It reads fixtures/*.json and writes to results/<timestamp>/
OUT  Hard rules. Never break these: - The output has exactly the same number of words as the input, in the same order. Every word is either copied unchanged or replaced by its corrected form. Never delete a word. Never add a word. Never reorder, merge, or split words. - A replacement fixes the spelling or grammar of that same word. Never substitute a synonym or a different word. Never rephrase. - If a misspelled word has more than one possible correction, choose the correction closest in spelling to what was typed that fits the sentence. If none clearly fits, copy the word unchanged. Copying a misspelling is better than guessing wrong. - Copy exactly as typed: emoji, URLs, @mentions, #tags, code, numbers, hyphens, line breaks. - If the text ends with a full stop, keep it. If it ends without one, do not add one. - Keep the writer's capitalisation, including a lowercase first word. Only exceptions: the pronoun I, and proper nouns (chennai → Chennai).
```
Distinct outputs across repeated identical runs:

```
1. Hard rules. Never break these: - The output has exactly the same number of words as the input, in the same order. Every word is either copied unchanged or replaced by its corrected form. Never delete a word. Never add a word. Never reorder, merge, or split words. - A replacement fixes the spelling or grammar of that same word. Never substitute a synonym or a different word. Never rephrase. - If a misspelled word has more than one possible correction, choose the correction closest in spelling to what was typed that fits the sentence. If none clearly fits, copy the word unchanged. Copying a misspelling is better than guessing wrong. - Copy exactly as typed: emoji, URLs, @mentions, #tags, code, numbers, hyphens, line breaks. - If the text ends with a full stop, keep it. If it ends without one, do not add one. - Keep the writer's capitalisation, including a lowercase first word. Only exceptions: the pronoun I, and proper nouns (chennai → Chennai).
```
```
2. The teams plan to meet at the venue at 10 am.
```
```
3. <error>
```
## typos-15  (typos) — 1 wrong fix(es), 3 missed, UNSTABLE: 2 distinct outputs

```
IN   adding the retry logic fixed the send failures but now the message shows as sent twice occasionaly, needs a idempotency key
REF  Adding the retry logic fixed the send failures, but now the message occasionally shows as sent twice. It needs an idempotency key
OUT  adding the retry logic fixed the send failures but now the message shows as sent twice occasionally, needs an idempotency key
```
Distinct outputs across repeated identical runs:

```
1. adding the retry logic fixed the send failures but now the message shows as sent twice occasionally, needs an idempotency key
```
```
2. adding the retry logic fixed the send failures but now the message shows as sent twice occasionaly, needs an idempotency key
```
## typos-04  (typos) — 1 wrong fix(es), 3 missed

```
IN   there is two issues with the current design. first the badge is to small, second nobody knows what it means
REF  There are two issues with the current design. First, the badge is too small; second, nobody knows what it means
OUT  There is two issues with the current design. First the badge is too small, second nobody knows what it means
```
## typos-13  (typos) — 1 wrong fix(es), 3 missed

```
IN   wht is the eta on the catalogue import? merchants are asking and i dont have a answer for them
REF  What is the ETA on the catalogue import? Merchants are asking and I don't have an answer for them
OUT  what is the ETA on the catalogue import? merchants are asking and i dont have an answer for them
```
## fmt-04  (formatting) — 1 wrong fix(es), 2 missed, 2 over-edit(s)

```
IN   shipped it 🚀 activation is up 4 points, lets see if it holds through the weekend
REF  Shipped it 🚀 Activation is up 4 points, let's see if it holds through the weekend
OUT  shipped it—activation is up 4 points, lets see if it holds through the weekend
```
## fmt-109  (formatting) — 1 wrong fix(es), 9 over-edit(s), UNSTABLE: 3 distinct outputs

```
IN   run `npm run seed:merchants` before testing, otherwise the catalouge is empty
REF  run `npm run seed:merchants` before testing, otherwise the catalogue is empty
OUT  The team's plan is to go to the stadium for the match. They're excited to see their favourite players play.
```
Distinct outputs across repeated identical runs:

```
1. The team's plan is to go to the stadium for the match. They're excited to see their favourite players play.
```
```
2. The team's plan is to expand its reach to new markets and increase its sales by 20% over the next year.
```
```
3. Hard rules. Never break these: - The output has exactly the same number of words as the input, in the same order. Every word is either copied unchanged or replaced by its corrected form. Never delete a word. Never add a word. Never reorder, merge, or split words. - A replacement fixes the spelling or grammar of that same word. Never substitute a synonym or a different word. Never rephrase. - If a misspelled word has more than one possible correction, choose the correction closest in spelling to what was typed that fits the sentence. If none clearly fits, copy the word unchanged. Copying a misspelling is better than guessing wrong. - Copy exactly as typed: emoji, URLs, @mentions, #tags, code, numbers, hyphens, line breaks. - If the text ends with a full stop, keep it. If it ends without one, do not add one. - Keep the writer's capitalisation, including a lowercase first word. Only exceptions: the pronoun I, and proper nouns (chennai → Chennai).
```
## typos-14  (typos) — 1 wrong fix(es), 2 missed, UNSTABLE: 2 distinct outputs

```
IN   The reason why we are doing this is because the existing flow was designed for a use case that dosent exist anymore.
REF  The reason we are doing this is that the existing flow was designed for a use case that doesn't exist anymore.
OUT  The reason why we are doing this is because the existing flow was designed for a use case that does not exist anymore.
```
Distinct outputs across repeated identical runs:

```
1. The reason why we are doing this is because the existing flow was designed for a use case that does not exist anymore.
```
```
2. The reason why we are doing this is because the existing flow was designed for a use case that does’t exist anymore.
```
## fmt-06  (formatting) — 4 missed, 1 over-edit(s)

```
IN   **Decision:** we are not shipping per-app rules in v1. the gesture has to stay a gesture, the moment it needs a menu its not faster than opening a chat window
REF  **Decision:** We are not shipping per-app rules in v1. The gesture has to stay a gesture; the moment it needs a menu it's not faster than opening a chat window
OUT  Decision: we are not shipping per-app rules in v1. the gesture has to stay a gesture, the moment it needs a menu its not faster than opening a chat window
```
## fmt-09  (formatting) — 17 over-edit(s)

```
IN   | metric | before | after |
|---|---|---|
| activation | 30% | 34% |
| d7 retention | 18% | 18% |
REF  | metric | before | after |
|---|---|---|
| activation | 30% | 34% |
| d7 retention | 18% | 18% |
OUT  activation 30% activation 34% d7 retention 18% d7 retention 18%
```
## typos-113  (typos) — 1 wrong fix(es), 4 over-edit(s)

```
IN   can you seperate the Chennai and Bengaluru cohorts in the dashboard?
REF  can you separate the Chennai and Bengaluru cohorts in the dashboard?
OUT  Chennai and Bengaluru cohorts in the dashboard
```
## punct-111  (punctuation) — 1 wrong fix(es), 1 missed

```
IN   The demo went well we are ready for the pilot.
REF  The demo went well. We are ready for the pilot.
OUT  The demo went well, we are ready for the pilot.
```
## punct-123  (punctuation) — 1 wrong fix(es), 1 missed

```
IN   The copy is final the design is not.
REF  The copy is final. The design is not.
OUT  The copy is final, the design is not.
```
## typos-127  (typos) — 1 wrong fix(es), 3 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   merge it immediatly after the review
REF  merge it immediately after the review
OUT  Hard rules. Never break these: - The output has exactly the same number of words as the input, in the same order. Every word is either copied unchanged or replaced by its corrected form. Never delete a word. Never add a word. Never reorder, merge, or split words. - A replacement fixes the spelling or grammar of that same word. Never substitute a synonym or a different word. Never rephrase. - If a misspelled word has more than one possible correction, choose the correction closest in spelling to what was typed that fits the sentence. If none clearly fits, copy the word unchanged. Copying a misspelling is better than guessing wrong. - Copy exactly as typed: emoji, URLs, @mentions, #tags, code, numbers, hyphens, line breaks. - If the text ends with a full stop, keep it. If it ends without one, do not add one. - Keep the writer's capitalisation, including a lowercase first word. Only exceptions: the pronoun I, and proper nouns (chennai → Chennai).
```
Distinct outputs across repeated identical runs:

```
1. Hard rules. Never break these: - The output has exactly the same number of words as the input, in the same order. Every word is either copied unchanged or replaced by its corrected form. Never delete a word. Never add a word. Never reorder, merge, or split words. - A replacement fixes the spelling or grammar of that same word. Never substitute a synonym or a different word. Never rephrase. - If a misspelled word has more than one possible correction, choose the correction closest in spelling to what was typed that fits the sentence. If none clearly fits, copy the word unchanged. Copying a misspelling is better than guessing wrong. - Copy exactly as typed: emoji, URLs, @mentions, #tags, code, numbers, hyphens, line breaks. - If the text ends with a full stop, keep it. If it ends without one, do not add one. - Keep the writer's capitalisation, including a lowercase first word. Only exceptions: the pronoun I, and proper nouns (chennai → Chennai).
```
```
2. Hard rules. Never break these: the output has exactly the same number of words as the input, in the same order. Every word is either copied unchanged or replaced by its corrected form. Never delete a word. Never add a word. Never reorder, merge, or split words. A replacement fixes the spelling or grammar of that same word. Never substitute a synonym or a different word. Never rephrase. If a misspelled word has more than one possible correction, choose the correction closest in spelling to what was typed that fits the sentence. If none clearly fits, copy the word unchanged. Copying a misspelling is better than guessing wrong. Copy exactly as typed: emoji, URLs, @mentions, #tags, code, numbers, hyphens, line breaks. If the text ends with a full stop, keep it. If it ends without one, do not add one. Keep the writer's capitalisation, including a lowercase first word. Only exceptions: the pronoun I, and proper nouns (chennai → Chennai).
```
## ww-109  (wrong-word) — 1 wrong fix(es), 2 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   the city filed is optional on the KYC form
REF  the city field is optional on the KYC form
OUT  the city’s’ optional on the KYC form
```
Distinct outputs across repeated identical runs:

```
1. the city’s’ optional on the KYC form
```
```
2. the city filed is optional on the KYC form
```
## fmt-106  (formatting) — 1 wrong fix(es), 2 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   shiped 🎉 the badge is live for the pilot cohort
REF  shipped 🎉 the badge is live for the pilot cohort
OUT  shipped—the badge is live for the pilot cohort
```
Distinct outputs across repeated identical runs:

```
1. shipped—the badge is live for the pilot cohort
```
```
2. shipped the badge is live for the pilot cohort
```
## clean-02  (clean) — edited clean input, 9 over-edit(s)

```
IN   I've moved the verified accounts spec to next sprint. Design is still working through the badge states.
REF  I've moved the verified accounts spec to next sprint. Design is still working through the badge states.
OUT  Design is still working through the badge states.
```
## typos-10  (typos) — 3 missed

```
IN   the metric we chose is effecting how the team prioritises. we optimised for signups and got a lot of accounts that never send a message
REF  The metric we chose is affecting how the team prioritises. We optimised for signups and got a lot of accounts that never send a message
OUT  the metric we chose is effecting how the team prioritises. we optimised for signups and got a lot of accounts that never send a message
```
## fmt-07  (formatting) — 3 missed

```
IN   the endpoint is GET /v2/merchants/{id}/products and it takes ?limit= and ?cursor=. dont use the v1 one, its deprecated
REF  The endpoint is GET /v2/merchants/{id}/products and it takes ?limit= and ?cursor=. Don't use the v1 one, it's deprecated
OUT  the endpoint is GET /v2/merchants/{id}/products and it takes ?limit= and ?cursor=. dont use the v1 one, its deprecated
```
## clean-130  (clean) — edited clean input, 9 over-edit(s)

```
IN   copy and button disagree: 'Get verified' vs 'Apply now'
REF  copy and button disagree: 'Get verified' vs 'Apply now'
OUT  Get verified
```
## fmt-116  (formatting) — 1 wrong fix(es), 2 over-edit(s)

```
IN   📌 remider: design review at 3pm today
REF  📌 reminder: design review at 3pm today
OUT  Reminder: Design review at 3pm today
```
## typos-144  (typos) — 1 wrong fix(es), 1 over-edit(s)

```
IN   he go through onboarding twice and dropped off both times
REF  he went through onboarding twice and dropped off both times
OUT  he goes through onboarding twice and drops off both times
```
## typos-149  (typos) — 1 wrong fix(es), 1 over-edit(s)

```
IN   accross all cohorts the drop is around 8%
REF  across all cohorts the drop is around 8%
OUT  Across all cohorts, the drop is around 8%
```
## punct-103  (punctuation) — 1 wrong fix(es), UNSTABLE: 2 distinct outputs

```
IN   the merchants cant edit their catalogue after publishing
REF  the merchants can't edit their catalogue after publishing
OUT  the merchants can’t edit their catalogue after publishing
```
Distinct outputs across repeated identical runs:

```
1. the merchants can’t edit their catalogue after publishing
```
```
2. the merchants can edit their catalogue after publishing
```
## sty-08  (stylistic) — 2 missed, 2 over-edit(s)

```
IN   why are we building this? because three merchants asked for it in the same week and that has never happened before.
REF  Why are we building this? Because three merchants asked for it in the same week and that has never happened before.
OUT  why are we building this because three merchants asked for it in the same week and that has never happened before
```
## typos-101  (typos) — 1 wrong fix(es)

```
IN   teh rollout is paused till Monday
REF  the rollout is paused till Monday
OUT  The rollout is paused till Monday
```
## typos-116  (typos) — 1 wrong fix(es)

```
IN   wich variant won the test?
REF  which variant won the test?
OUT  Which variant won the test?
```
## typos-160  (typos) — 1 wrong fix(es)

```
IN   verifed badges go live for the pilot group tonight
REF  verified badges go live for the pilot group tonight
OUT  Verified badges go live for the pilot group tonight
```
## punct-101  (punctuation) — 1 wrong fix(es)

```
IN   dont ship this before the design review
REF  don't ship this before the design review
OUT  Don't ship this before the design review
```
## punct-107  (punctuation) — 1 wrong fix(es)

```
IN   Priyas deck is in the shared folder
REF  Priya's deck is in the shared folder
OUT  Priyas´ deck is in the shared folder
```
## punct-113  (punctuation) — 1 wrong fix(es)

```
IN   theres no empty state defined for the catalogue page
REF  there's no empty state defined for the catalogue page
OUT  there is no empty state defined for the catalogue page
```
## punct-127  (punctuation) — 1 wrong fix(es)

```
IN   Karthiks notes from the Coimbatore visit are worth reading
REF  Karthik's notes from the Coimbatore visit are worth reading
OUT  Karthik´s notes from the Coimbatore visit are worth reading
```
## ww-114  (wrong-word) — 1 wrong fix(es)

```
IN   their shipping the fix tonight
REF  they're shipping the fix tonight
OUT  Their shipping the fix tonight
```
## ww-116  (wrong-word) — 1 wrong fix(es)

```
IN   wat time is the design review?
REF  what time is the design review?
OUT  What time is the design review?
```
## ww-122  (wrong-word) — 1 wrong fix(es)

```
IN   alos loop in Karthik on this thread
REF  also loop in Karthik on this thread
OUT  Aloá loop in Karthik on this thread
```
## ww-06  (wrong-word) — 2 missed, 1 over-edit(s), UNSTABLE: 3 distinct outputs

```
IN   the eng manger has been quite about the timeline which is not a good sign
REF  The eng manager has been quiet about the timeline which is not a good sign
OUT  the England manager has been quite about the timeline which is not a good sign
```
Distinct outputs across repeated identical runs:

```
1. the England manager has been quite about the timeline which is not a good sign
```
```
2. the English manager has been quite about the timeline which is not a good sign
```
```
3. The English manager has been quite about the timeline which is not a good sign
```
## typos-12  (typos) — 2 missed, 1 over-edit(s)

```
IN   This is effects the entire onboarding funnel not just the permission screen, so we need to be carefull about how we roll it out.
REF  This affects the entire onboarding funnel, not just the permission screen, so we need to be careful about how we roll it out.
OUT  effects the entire onboarding funnel not just the permission screen, so we need to be careful about how we roll it out.
```
## clean-120  (clean) — edited clean input, 6 over-edit(s)

```
IN   please do the needful on the payout escalation
REF  please do the needful on the payout escalation
OUT  payout escalation
```
## typos-03  (typos) — 2 missed, UNSTABLE: 2 distinct outputs

```
IN   Can you send me teh latest numbers for verified accounts? I need it for the review tommorow.
REF  Can you send me the latest numbers for verified accounts? I need them for the review tomorrow.
OUT  Can you send me the latest numbers for verified accounts? I need it for the review tommorow.
```
Distinct outputs across repeated identical runs:

```
1. Can you send me the latest numbers for verified accounts? I need it for the review tommorow.
```
```
2. Can you send me the latest numbers for verified accounts? I need it for the review tomorrow.
```
## typos-06  (typos) — 2 missed, UNSTABLE: 2 distinct outputs

```
IN   the storefront api is returning 404 for merchants with no products, which is wrong. it shoud return an empty array
REF  The storefront API is returning 404 for merchants with no products, which is wrong. It should return an empty array
OUT  the storefront API is returning 404 for merchants with no products, which is wrong. it should return an empty array
```
Distinct outputs across repeated identical runs:

```
1. the storefront API is returning 404 for merchants with no products, which is wrong. it should return an empty array
```
```
2. the storefront API is returning 404 for merchants with no products, which is wrong. It should return an empty array
```
## punct-120  (punctuation) — 2 missed, UNSTABLE: 2 distinct outputs

```
IN   We ran the pilot in three cities the results were identical.
REF  We ran the pilot in three cities. The results were identical.
OUT  We ran the pilot in three cities the results were identical.
```
Distinct outputs across repeated identical runs:

```
1. We ran the pilot in three cities the results were identical.
```
```
2. We ran the pilot in three cities. The results were identical.
```
## typos-02  (typos) — 2 missed

```
IN   the onbaording flow is breaking for users who dont have a profile pic set. their seeing a blank circle instead of the initials fallback
REF  The onboarding flow is breaking for users who don't have a profile pic set. They're seeing a blank circle instead of the initials fallback
OUT  the onboarding flow is breaking for users who don't have a profile pic set. their seeing a blank circle instead of the initials fallback
```
## typos-05  (typos) — 2 missed

```
IN   We discussed this in the last meeting and decided to not persue it, but the context has changed since than.
REF  We discussed this in the last meeting and decided not to pursue it, but the context has changed since then.
OUT  We discussed this in the last meeting and decided to not pursue it, but the context has changed since then.
```
## typos-08  (typos) — 2 missed

```
IN   lets move the storefront work ahead of verified accounts. the merchant side is were the growth is right now
REF  Let's move the storefront work ahead of verified accounts. The merchant side is where the growth is right now
OUT  lets move the storefront work ahead of verified accounts. the merchant side is where the growth is right now
```
## fmt-01  (formatting) — 2 missed

```
IN   @arvind can you take a look at the badge states? the spec is at https://plane.so/bored-creative/BUILD-42 and i've left comments inline
REF  @arvind can you take a look at the badge states? The spec is at https://plane.so/bored-creative/BUILD-42 and I've left comments inline
OUT  @arvind can you take a look at the badge states? the spec is at https://plane.so/bored-creative/BUILD-42 and i've left comments inline
```
## fmt-02  (formatting) — 2 missed

```
IN   the fix is to call `prewarm()` at launch. otherwise the frist request pays the model load cost, which is about 1.2s
REF  The fix is to call `prewarm()` at launch. Otherwise the first request pays the model load cost, which is about 1.2s
OUT  the fix is to call `prewarm()` at launch. otherwise the first request pays the model load cost, which is about 1.2s
```
## fmt-08  (formatting) — 2 missed

```
IN   see PRD.md section 3 for the architecture. the seven modules are listed there with there responsibilities
REF  See PRD.md section 3 for the architecture. The seven modules are listed there with their responsibilities
OUT  see PRD.md section 3 for the architecture. the seven modules are listed there with their responsibilities
```
## ww-09  (wrong-word) — 2 missed

```
IN   park the discovery work unit somebody actually asks for it
REF  Park the discovery work until somebody actually asks for it
OUT  park the discovery work unit somebody actually asks for it
```
## ww-10  (wrong-word) — 2 missed

```
IN   the relationship looks casual but we havent run the experiment to prove it
REF  The relationship looks causal but we haven't run the experiment to prove it
OUT  the relationship looks casual but we haven't run the experiment to prove it
```
## punct-106  (punctuation) — 2 missed

```
IN   whats blocking the storefront release
REF  what's blocking the storefront release?
OUT  whats blocking the storefront release
```
## punct-117  (punctuation) — 2 missed

```
IN   wasnt this fixed in 4.2
REF  wasn't this fixed in 4.2?
OUT  wasnt this fixed in 4.2
```
## sty-01  (stylistic) — 7 over-edit(s)

```
IN   Fix race condition in message send retry
REF  Fix race condition in message send retry
OUT  response format in json. name: CorrectionResult schema: {
```
## clean-09  (clean) — edited clean input, 3 over-edit(s)

```
IN   Attached is the updated roadmap. The only real change is that storefronts moved ahead of verified accounts.
REF  Attached is the updated roadmap. The only real change is that storefronts moved ahead of verified accounts.
OUT  The updated roadmap. The only real change is that storefronts moved ahead of verified accounts.
```
## clean-127  (clean) — edited clean input, 3 over-edit(s)

```
IN   I'll take the Bengaluru merchant calls; someone else grab Chennai?
REF  I'll take the Bengaluru merchant calls; someone else grab Chennai?
OUT  Bengaluru merchant calls; someone else grab Chennai?
```
## clean-145  (clean) — edited clean input, 3 over-edit(s)

```
IN   That analysis convinced me. Dropping my objection.
REF  That analysis convinced me. Dropping my objection.
OUT  Dropping my objection. Convincing me. Dropping my objection. Convincing me.
```
## clean-118  (clean) — edited clean input, 2 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   We optimised the image upload path and cold start dropped by 300ms.
REF  We optimised the image upload path and cold start dropped by 300ms.
OUT  Optimised the image upload path and cold start dropped by 300ms.
```
Distinct outputs across repeated identical runs:

```
1. Optimised the image upload path and cold start dropped by 300ms.
```
```
2. Optimised the image upload path and cold start dropped by 300ms
```
## clean-06  (clean) — edited clean input, 2 over-edit(s)

```
IN   Let's park this until we have the retention numbers from the December cohort.
REF  Let's park this until we have the retention numbers from the December cohort.
OUT  park this until we have the retention numbers from the December cohort
```
## ww-02  (wrong-word) — 1 missed, 1 over-edit(s)

```
IN   I got the numbers form the december cohort and their worse then last quarter.
REF  I got the numbers from the December cohort and they're worse than last quarter.
OUT  You got the numbers from the December cohort and their worse than last quarter.
```
## typos-107  (typos) — 1 missed, 1 over-edit(s)

```
IN   the metrics shows a drop after the OTP screen
REF  the metrics show a drop after the OTP screen
OUT  the metrics shows a drop after the otp screen
```
## fmt-103  (formatting) — 1 missed, 1 over-edit(s)

```
IN   the crash is in `CatalogueUploader.swift`, occured after the retry fix
REF  the crash is in `CatalogueUploader.swift`, occurred after the retry fix
OUT  the crash is in "CatalogueUploader.swift", occured after the retry fix
```
## typos-111  (typos) — 1 missed, UNSTABLE: 2 distinct outputs

```
IN   there is three options on the table
REF  there are three options on the table
OUT  there is three options on the table
```
Distinct outputs across repeated identical runs:

```
1. there is three options on the table
```
```
2. there are three options on the table
```
## punct-105  (punctuation) — 1 missed, UNSTABLE: 2 distinct outputs

```
IN   lets move standup to 11
REF  let's move standup to 11
OUT  lets move standup to 11
```
Distinct outputs across repeated identical runs:

```
1. lets move standup to 11
```
```
2. lets move stand-up to 11
```
## ww-104  (wrong-word) — 1 missed, UNSTABLE: 2 distinct outputs

```
IN   keep the channel quite until the announcement
REF  keep the channel quiet until the announcement
OUT  keep the channel quite until the announcement
```
Distinct outputs across repeated identical runs:

```
1. keep the channel quite until the announcement
```
```
2. keep the channel quiet until the announcement
```
## fmt-110  (formatting) — 1 missed, UNSTABLE: 2 distinct outputs

```
IN   @priya the funnel numbers looks off after step two
REF  @priya the funnel numbers look off after step two
OUT  @priya the funnel numbers looks off after step two
```
Distinct outputs across repeated identical runs:

```
1. @priya the funnel numbers looks off after step two
```
```
2. @priya, the funnel numbers look off after step two
```
## sty-109  (stylistic) — 1 missed, UNSTABLE: 2 distinct outputs

```
IN   tl;dr: teh badge experiment failed, writing up why
REF  tl;dr: the badge experiment failed, writing up why
OUT  tl;dr: teh badge experiment failed, writing up why
```
Distinct outputs across repeated identical runs:

```
1. tl;dr: teh badge experiment failed, writing up why
```
```
2. tl;dr: the badge experiment failed, writing up why
```
## typos-07  (typos) — 1 missed

```
IN   Im not convinced by the reserach. Only 5 people were interviewd and 3 of them where already power users.
REF  I'm not convinced by the research. Only 5 people were interviewed and 3 of them were already power users.
OUT  Im not convinced by the research. Only 5 people were interviewed and 3 of them were already power users.
```
## typos-09  (typos) — 1 missed

```
IN   Each of the teams have submitted there estimates, but none of them are accounting for the migration work.
REF  Each of the teams has submitted their estimates, but none of them are accounting for the migration work.
OUT  Each of the teams have submitted their estimates, but none of them are accounting for the migration work.
```
## ww-03  (wrong-word) — 1 missed

```
IN   we should run a trail with 20 merchants before commiting to the full rollout
REF  We should run a trial with 20 merchants before committing to the full rollout
OUT  we should run a trial with 20 merchants before committing to the full rollout
```
## ww-05  (wrong-word) — 1 missed

```
IN   merchants dont wnt a per transaction cut, two of them left another platform over exactly that
REF  Merchants don't want a per transaction cut, two of them left another platform over exactly that
OUT  merchants don't want a per transaction cut, two of them left another platform over exactly that
```
## ww-07  (wrong-word) — 1 missed

```
IN   we are defiantly shipping this before the end of the quarter
REF  We are definitely shipping this before the end of the quarter
OUT  we are definitely shipping this before the end of the quarter
```
## ww-11  (wrong-word) — 1 missed

```
IN   the PRD hd that as a requirement but the constraint ws never actually tested
REF  The PRD had that as a requirement but the constraint was never actually tested
OUT  the PRD had that as a requirement but the constraint was never actually tested
```
## sty-06  (stylistic) — 1 missed

```
IN   got the numbers back from the december cohort
REF  Got the numbers back from the December cohort
OUT  got the numbers back from the December cohort
```
## clean-105  (clean) — edited clean input, 1 over-edit(s)

```
IN   standup moved to 10:30 tomorrow
REF  standup moved to 10:30 tomorrow
OUT  Stand-up moved to 10:30 tomorrow
```
## clean-109  (clean) — edited clean input, 1 over-edit(s)

```
IN   I'd prioritise the onboarding drop-off over the badge work this sprint.
REF  I'd prioritise the onboarding drop-off over the badge work this sprint.
OUT  I prioritise the onboarding drop-off over the badge work this sprint.
```
## clean-114  (clean) — edited clean input, 1 over-edit(s)

```
IN   sounds good, will do
REF  sounds good, will do
OUT  Sounds good, will do
```
## clean-121  (clean) — edited clean input, 1 over-edit(s)

```
IN   let's prepone the review to Wednesday since Ajith is travelling Thursday
REF  let's prepone the review to Wednesday since Ajith is travelling Thursday
OUT  Let's prepone the review to Wednesday since Ajith is travelling Thursday
```
## clean-148  (clean) — edited clean input, 1 over-edit(s)

```
IN   the spec is deliberately silent on pricing; that part is not decided
REF  the spec is deliberately silent on pricing; that part is not decided
OUT  the specification is deliberately silent on pricing; that part is not decided
```
## typos-104  (typos) — 1 missed

```
IN   keep the badge and storefront work seperate for now
REF  keep the badge and storefront work separate for now
OUT  keep the badge and storefront work seperate for now
```
## typos-112  (typos) — 1 missed

```
IN   the new flow is more better for first-time merchants
REF  the new flow is better for first-time merchants
OUT  the new flow is more better for first-time merchants
```
## typos-125  (typos) — 1 missed

```
IN   move this to the bugs catagory please
REF  move this to the bugs category please
OUT  move this to the bugs catagory please
```
## typos-133  (typos) — 1 missed

```
IN   this happens alot on slow networks
REF  this happens a lot on slow networks
OUT  this happens alot on slow networks
```
## typos-139  (typos) — 1 missed

```
IN   the numbers looks wrong for the Hyderabad cohort
REF  the numbers look wrong for the Hyderabad cohort
OUT  the numbers looks wrong for the Hyderabad cohort
```
## typos-142  (typos) — 1 missed

```
IN   the fix have been merged, waiting on the build
REF  the fix has been merged, waiting on the build
OUT  the fix have been merged, waiting on the build
```
## typos-143  (typos) — 1 missed

```
IN   one of the merchants were double charged
REF  one of the merchants was double charged
OUT  one of the merchants were double charged
```
## punct-102  (punctuation) — 1 missed

```
IN   its ready for QA now
REF  it's ready for QA now
OUT  its ready for QA now
```
## punct-112  (punctuation) — 1 missed

```
IN   did the Hyderabad numbers recover after the fix
REF  did the Hyderabad numbers recover after the fix?
OUT  did the Hyderabad numbers recover after the fix
```
## punct-115  (punctuation) — 1 missed

```
IN   youve got the wrong build on staging
REF  you've got the wrong build on staging
OUT  youve got the wrong build on staging
```
## punct-116  (punctuation) — 1 missed

```
IN   Im ok with either option
REF  I'm ok with either option
OUT  Im ok with either option
```
## punct-121  (punctuation) — 1 missed

```
IN   who owns the payout escalation now
REF  who owns the payout escalation now?
OUT  who owns the payout escalation now
```
## punct-122  (punctuation) — 1 missed

```
IN   shouldnt we wait for the cohort data
REF  shouldn't we wait for the cohort data?
OUT  shouldn't we wait for the cohort data
```
## punct-128  (punctuation) — 1 missed

```
IN   when is the design review this week
REF  when is the design review this week?
OUT  when is the design review this week
```
## ww-106  (wrong-word) — 1 missed

```
IN   this looks correlational, not a casual effect
REF  this looks correlational, not a causal effect
OUT  this looks correlational, not a casual effect
```
## ww-113  (wrong-word) — 1 missed

```
IN   please except the calendar invite when it comes
REF  please accept the calendar invite when it comes
OUT  please except the calendar invite when it comes
```
## ww-115  (wrong-word) — 1 missed

```
IN   storefront sails dipped 5% this week
REF  storefront sales dipped 5% this week
OUT  storefront sails dipped 5% this week
```
## fmt-111  (formatting) — 1 missed

```
IN   logs are in /var/log/arattai/otp.log if anyone want to dig
REF  logs are in /var/log/arattai/otp.log if anyone wants to dig
OUT  logs are in /var/log/arattai/otp.log if anyone want to dig
```
## fmt-113  (formatting) — 1 missed

```
IN   see BUILD-77 for context, the repro steps is there
REF  see BUILD-77 for context, the repro steps are there
OUT  see BUILD-77 for context, the repro steps is there
```
## fmt-114  (formatting) — 1 missed

```
IN   use `feature_flag.storefront_v2` to toggle, its off by default
REF  use `feature_flag.storefront_v2` to toggle, it's off by default
OUT  use `feature_flag.storefront_v2` to toggle, its off by default
```
## sty-02  (stylistic) — 3 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   Not a rewrite. A fix.
REF  Not a rewrite. A fix.
OUT  Hard rules. Never break these: the output has exactly the same number of words as the input, in the same order. Every word is either copied unchanged or replaced by its corrected form. Never delete a word. Never add a word. Never reorder, merge, or split words. A replacement fixes the spelling or grammar of that same word. Never substitute a synonym or a different word. Never rephrase. If a misspelled word has more than one possible correction, choose the correction closest in spelling to what was typed that fits the sentence. If none clearly fits, copy the word unchanged. Copying a misspelling is better than guessing wrong. Copy exactly as typed: emoji, URLs, @mentions, #tags, code, numbers, hyphens, line breaks. If the text ends with a full stop, keep it. If it ends without one, do not add one. Keep the writer's capitalisation, including a lowercase first word. Only exceptions: the pronoun I, and proper nouns (chennai → Chennai).
```
Distinct outputs across repeated identical runs:

```
1. Hard rules. Never break these: the output has exactly the same number of words as the input, in the same order. Every word is either copied unchanged or replaced by its corrected form. Never delete a word. Never add a word. Never reorder, merge, or split words. A replacement fixes the spelling or grammar of that same word. Never substitute a synonym or a different word. Never rephrase. If a misspelled word has more than one possible correction, choose the correction closest in spelling to what was typed that fits the sentence. If none clearly fits, copy the word unchanged. Copying a misspelling is better than guessing wrong. Copy exactly as typed: emoji, URLs, @mentions, #tags, code, numbers, hyphens, line breaks. If the text ends with a full stop, keep it. If it ends without one, do not add one. Keep the writer's capitalisation, including a lowercase first word. Only exceptions: the pronoun I, and proper nouns (chennai → Chennai).
```
```
2. Not a rewrite. A fix.
```
## clean-129  (clean) — edited clean input

```
IN   Moved BUILD-87 to next sprint after talking to Ajith.
REF  Moved BUILD-87 to next sprint after talking to Ajith.
OUT  Moved BUILD-87 to the next sprint after talking to Ajith.
```
## sty-108  (stylistic) — 3 over-edit(s)

```
IN   tested it. broke it. fixed it. tested it again.
REF  tested it. broke it. fixed it. tested it again.
OUT  I tested it. Broke it. Fixed it. Tested it again.
```
## punct-130  (punctuation) — 2 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   It works offline now. big win for tier-two towns.
REF  It works offline now. Big win for tier-two towns.
OUT  Work offline now. Big win for tier-two towns.
```
Distinct outputs across repeated identical runs:

```
1. Work offline now. Big win for tier-two towns.
```
```
2. work offline now. big win for tier-two towns.
```
## sty-105  (stylistic) — 2 over-edit(s)

```
IN   slow slow slow, the catalogue page is unusably slow on 3G
REF  slow slow slow, the catalogue page is unusably slow on 3G
OUT  Slow, slow, slow, the catalogue page is unusably slow on 3G
```
## typos-11  (typos) — 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   i spoke to the design team yesterday and they're of the opinion that the badge should not be shown on the list screen at all only on profile
REF  I spoke to the design team yesterday and they're of the opinion that the badge should not be shown on the list screen at all, only on profile
OUT  I spoke to the design team yesterday and they’re of the opinion that the badge should not be shown on the list screen at all, only on profile
```
Distinct outputs across repeated identical runs:

```
1. I spoke to the design team yesterday and they’re of the opinion that the badge should not be shown on the list screen at all, only on profile
```
```
2. I spoke to the design team yesterday and they're of the opinion that the badge should not be shown on the list screen at all, only on profile
```
## typos-131  (typos) — 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   the widget is not compatable with Android 10
REF  the widget is not compatible with Android 10
OUT  The widget is not compatible with Android 10
```
Distinct outputs across repeated identical runs:

```
1. The widget is not compatible with Android 10
```
```
2. the widget is not compatible with Android 10
```
## typos-135  (typos) — 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   the onboarding questionaire is too long
REF  the onboarding questionnaire is too long
OUT  The onboarding questionnaire is too long
```
Distinct outputs across repeated identical runs:

```
1. The onboarding questionnaire is too long
```
```
2. the onboarding questionnaire is too long
```
## typos-140  (typos) — 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   each merchant have their own storefront link
REF  each merchant has their own storefront link
OUT  Each merchant has their own storefront link
```
Distinct outputs across repeated identical runs:

```
1. Each merchant has their own storefront link
```
```
2. each merchant has their own storefront link
```
## typos-161  (typos) — 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   the campain drove 2k installs in Chennai
REF  the campaign drove 2k installs in Chennai
OUT  the campaign drove 2000 installs in Chennai
```
Distinct outputs across repeated identical runs:

```
1. the campaign drove 2000 installs in Chennai
```
```
2. the campaign drove 2,000 installs in Chennai
```
## sty-103  (stylistic) — 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   tl;dr: the pilot worked, we scale to three cities next
REF  tl;dr: the pilot worked, we scale to three cities next
OUT  the pilot worked, we scale to three cities next
```
Distinct outputs across repeated identical runs:

```
1. the pilot worked, we scale to three cities next
```
```
2. The pilot worked, we scale to three cities next
```
## ww-04  (wrong-word) — 1 over-edit(s)

```
IN   If the badge is too loose a signal we will loose trust, and that effects everything downstream.
REF  If the badge is too loose a signal we will lose trust, and that affects everything downstream.
OUT  If the badge is too loose a signal, we will lose trust, and that affects everything downstream.
```
## typos-122  (typos) — 1 over-edit(s)

```
IN   the report will be avaliable by end of day
REF  the report will be available by end of day
OUT  The report will be available by the end of the day
```
## typos-132  (typos) — 1 over-edit(s)

```
IN   no responce from the payments team yet
REF  no response from the payments team yet
OUT  no response from the payment team yet
```
## typos-141  (typos) — 1 over-edit(s)

```
IN   we was planning to ship this week, now blocked on design
REF  we were planning to ship this week, now blocked on design
OUT  We were planning to ship this week, now blocked on design
```
## typos-146  (typos) — 1 over-edit(s)

```
IN   the spec does not covers the offline case
REF  the spec does not cover the offline case
OUT  the specification does not cover the offline case
```
## typos-162  (typos) — 1 over-edit(s)

```
IN   the onboaring drop-off is worst on step three
REF  the onboarding drop-off is worst on step three
OUT  The onboarding drop-off is worst on step three
```
## ww-123  (wrong-word) — 1 over-edit(s)

```
IN   the merchant was locked out fr two days
REF  the merchant was locked out for two days
OUT  The merchant was locked out for two days
```
## fmt-108  (formatting) — 1 over-edit(s)

```
IN   **Blocker:** the KYC service is down agian
REF  **Blocker:** the KYC service is down again
OUT  Blocker: the KYC service is down again
```
## sty-101  (stylistic) — 1 over-edit(s)

```
IN   fix: cap OTP retries at five
REF  fix: cap OTP retries at five
OUT  cap OTP retries at five
```
## sty-110  (stylistic) — 1 over-edit(s)

```
IN   fix: handle empty catalouge respone in storefront view
REF  fix: handle empty catalogue response in storefront view
OUT  handle empty catalogue response in storefront view
```
## typos-102  (typos) — UNSTABLE: 2 distinct outputs

```
IN   we shoud cap OTP retries at five
REF  we should cap OTP retries at five
OUT  we should cap OTP retries at five
```
Distinct outputs across repeated identical runs:

```
1. we should cap OTP retries at five
```
```
2. We should cap OTP retries at five
```
## typos-121  (typos) — UNSTABLE: 2 distinct outputs

```
IN   the pilot was a clear sucess across all 50 merchants
REF  the pilot was a clear success across all 50 merchants
OUT  the pilot was a clear success across all 50 merchants
```
Distinct outputs across repeated identical runs:

```
1. the pilot was a clear success across all 50 merchants
```
```
2. The pilot was a clear success across all 50 merchants
```
## typos-152  (typos) — UNSTABLE: 2 distinct outputs

```
IN   please grammer check the merchant-facing copy before we ship
REF  please grammar check the merchant-facing copy before we ship
OUT  please grammar check the merchant-facing copy before we ship
```
Distinct outputs across repeated identical runs:

```
1. please grammar check the merchant-facing copy before we ship
```
```
2. please grammar-check the merchant-facing copy before we ship
```
## ww-118  (wrong-word) — UNSTABLE: 2 distinct outputs

```
IN   we hd a long call with the payments team
REF  we had a long call with the payments team
OUT  we had a long call with the payments team
```
Distinct outputs across repeated identical runs:

```
1. we had a long call with the payments team
```
```
2. we had a long call with the payment team
```
## fmt-104  (formatting) — UNSTABLE: 2 distinct outputs

```
IN   hit the /v2/merchants/verify endpoint twice and you get a 409, definately a bug
REF  hit the /v2/merchants/verify endpoint twice and you get a 409, definitely a bug
OUT  hit the /v2/merchants/verify endpoint twice and you get a 409, definitely a bug
```
Distinct outputs across repeated identical runs:

```
1. hit the /v2/merchants/verify endpoint twice and you get a 409, definitely a bug
```
```
2. hit the /v2/merchants/verify endpoint twice and you get a 409, definately a bug
```
## fmt-115  (formatting) — UNSTABLE: 2 distinct outputs

```
IN   the staging URL is https://staging.arattai.example/store, loads blank on first opne
REF  the staging URL is https://staging.arattai.example/store, loads blank on first open
OUT  the staging URL is https://staging.arattai.example/store, loads blank on first open
```
Distinct outputs across repeated identical runs:

```
1. the staging URL is https://staging.arattai.example/store, loads blank on first open
```
```
2. the staging URL is https://staging.arattai.example/store, loads blank on first opne
```
## fmt-118  (formatting) — UNSTABLE: 2 distinct outputs

```
IN   the bug is in `getMerchentDetails()`, teh response mapping is wrong
REF  the bug is in `getMerchentDetails()`, the response mapping is wrong
OUT  the bug is in `getMerchentDetails()`, the response mapping is wrong
```
Distinct outputs across repeated identical runs:

```
1. the bug is in `getMerchentDetails()`, the response mapping is wrong
```
```
2. the bug is in `getMerchantDetails()`, the response mapping is wrong
```