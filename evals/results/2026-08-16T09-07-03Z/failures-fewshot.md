# fewshot — failures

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
## ww-01  (wrong-word) — 2 wrong fix(es), 1 missed, 11 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   The clause you told me to remove is wining - arguable. Because the score which demotes my mode is written specifically when the PRD hd that as a reuirement. I am not gong to wat tanglish thngs in the output that I'm going to use this tool on.
REF  The clause you told me to remove is winning - arguable. Because the score which demotes my mode is written specifically when the PRD had that as a requirement. I am not going to want tanglish things in the output that I'm going to use this tool on.
OUT  The score which demotes my mode is written specifically when the PRD hd that as a requirement. I am not going to watch tanglish things in the output that I'm going to use this tool on.
```
Distinct outputs across repeated identical runs:

```
1. The score which demotes my mode is written specifically when the PRD hd that as a requirement. I am not going to watch tanglish things in the output that I'm going to use this tool on.
```
```
2. Can you check whether the banner change is live yet?
```
## typos-15  (typos) — 1 wrong fix(es), 3 missed

```
IN   adding the retry logic fixed the send failures but now the message shows as sent twice occasionaly, needs a idempotency key
REF  Adding the retry logic fixed the send failures, but now the message occasionally shows as sent twice. It needs an idempotency key
OUT  adding the retry logic fixed the send failures but now the message shows as sent twice occasionally, needs an idempotency key
```
## fmt-04  (formatting) — 1 wrong fix(es), 2 missed, 2 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   shipped it 🚀 activation is up 4 points, lets see if it holds through the weekend
REF  Shipped it 🚀 Activation is up 4 points, let's see if it holds through the weekend
OUT  shipped it—activation is up 4 points, lets see if it holds through the weekend
```
Distinct outputs across repeated identical runs:

```
1. shipped it—activation is up 4 points, lets see if it holds through the weekend
```
```
2. shipped it 🚀 activation is up 4 points, lets see if it holds through the weekend
```
## fmt-07  (formatting) — 1 wrong fix(es), 2 missed, 2 over-edit(s)

```
IN   the endpoint is GET /v2/merchants/{id}/products and it takes ?limit= and ?cursor=. dont use the v1 one, its deprecated
REF  The endpoint is GET /v2/merchants/{id}/products and it takes ?limit= and ?cursor=. Don't use the v1 one, it's deprecated
OUT  GET /v2/merchants/{id}/products and it takes ?limit= and ?cursor=. dont use the v1 one, its deprecated
```
## sty-05  (stylistic) — 5 missed

```
IN   we tried it. it didnt work. we tried something else. that didnt work either. the third thing worked and we still dont fully know why
REF  We tried it. It didn't work. We tried something else. That didn't work either. The third thing worked and we still don't fully know why
OUT  we tried it. it didn't work. we tried something else. that didn't work either. the third thing worked and we still don't fully know why
```
## typos-113  (typos) — 1 wrong fix(es), 9 over-edit(s)

```
IN   can you seperate the Chennai and Bengaluru cohorts in the dashboard?
REF  can you separate the Chennai and Bengaluru cohorts in the dashboard?
OUT  Can you check whether the banner change is live yet?
```
## typos-14  (typos) — 1 wrong fix(es), 2 missed

```
IN   The reason why we are doing this is because the existing flow was designed for a use case that dosent exist anymore.
REF  The reason we are doing this is that the existing flow was designed for a use case that doesn't exist anymore.
OUT  The reason why we are doing this is because the existing flow was designed for a use case that does not exist anymore.
```
## fmt-06  (formatting) — 4 missed, 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   **Decision:** we are not shipping per-app rules in v1. the gesture has to stay a gesture, the moment it needs a menu its not faster than opening a chat window
REF  **Decision:** We are not shipping per-app rules in v1. The gesture has to stay a gesture; the moment it needs a menu it's not faster than opening a chat window
OUT  Decision: we are not shipping per-app rules in v1. the gesture has to stay a gesture, the moment it needs a menu its not faster than opening a chat window
```
Distinct outputs across repeated identical runs:

```
1. Decision: we are not shipping per-app rules in v1. the gesture has to stay a gesture, the moment it needs a menu its not faster than opening a chat window
```
```
2. Decision: we are not shipping per-app rules in v1. The gesture has to stay a gesture, the moment it needs a menu it is not faster than opening a chat window
```
## fmt-09  (formatting) — 16 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   | metric | before | after |
|---|---|---|
| activation | 30% | 34% |
| d7 retention | 18% | 18% |
REF  | metric | before | after |
|---|---|---|
| activation | 30% | 34% |
| d7 retention | 18% | 18% |
OUT  activation 30% 34% d7 retention 18% 18%
```
Distinct outputs across repeated identical runs:

```
1. activation 30% 34% d7 retention 18% 18%
```
```
2. activation: 30% | d7 retention: 18% |
```
## typos-04  (typos) — 4 missed

```
IN   there is two issues with the current design. first the badge is to small, second nobody knows what it means
REF  There are two issues with the current design. First, the badge is too small; second, nobody knows what it means
OUT  there are two issues with the current design. first the badge is too small, second nobody knows what it means
```
## ww-113  (wrong-word) — 1 wrong fix(es), 6 over-edit(s)

```
IN   please except the calendar invite when it comes
REF  please accept the calendar invite when it comes
OUT  Can you check whether the banner change is live yet?
```
## typos-125  (typos) — 1 wrong fix(es), 5 over-edit(s)

```
IN   move this to the bugs catagory please
REF  move this to the bugs category please
OUT  Can you check whether the banner change is live yet?
```
## typos-127  (typos) — 1 wrong fix(es), 5 over-edit(s)

```
IN   merge it immediatly after the review
REF  merge it immediately after the review
OUT  The second option is losing support - debatable.
```
## punct-123  (punctuation) — 1 wrong fix(es), 1 missed

```
IN   The copy is final the design is not.
REF  The copy is final. The design is not.
OUT  The copy is final, the design is not.
```
## typos-152  (typos) — 1 wrong fix(es), 3 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   please grammer check the merchant-facing copy before we ship
REF  please grammar check the merchant-facing copy before we ship
OUT  Please review the merchant-facing copy before we ship.
```
Distinct outputs across repeated identical runs:

```
1. Please review the merchant-facing copy before we ship.
```
```
2. Please check whether the banner change is live yet?
```
## fmt-02  (formatting) — 3 missed

```
IN   the fix is to call `prewarm()` at launch. otherwise the frist request pays the model load cost, which is about 1.2s
REF  The fix is to call `prewarm()` at launch. Otherwise the first request pays the model load cost, which is about 1.2s
OUT  the fix is to call `prewarm()` at launch. otherwise the frist request pays the model load cost, which is about 1.2s
```
## fmt-08  (formatting) — 3 missed

```
IN   see PRD.md section 3 for the architecture. the seven modules are listed there with there responsibilities
REF  See PRD.md section 3 for the architecture. The seven modules are listed there with their responsibilities
OUT  see PRD.md section 3 for the architecture. the seven modules are listed there with there responsibilities
```
## sty-10  (stylistic) — 3 missed

```
IN   i dont think the badge is the problem. i think nobody knows what verification buys them, and a badge cant fix that.
REF  I don't think the badge is the problem. I think nobody knows what verification buys them, and a badge can't fix that.
OUT  i don't think the badge is the problem. i think nobody knows what verification buys them, and a badge cant fix that.
```
## typos-101  (typos) — 1 wrong fix(es), 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   teh rollout is paused till Monday
REF  the rollout is paused till Monday
OUT  The rollout is paused until Monday
```
Distinct outputs across repeated identical runs:

```
1. The rollout is paused until Monday
```
```
2. the rollout is paused until Monday
```
## clean-130  (clean) — edited clean input, 8 over-edit(s)

```
IN   copy and button disagree: 'Get verified' vs 'Apply now'
REF  copy and button disagree: 'Get verified' vs 'Apply now'
OUT  Get verified vs Apply now
```
## punct-103  (punctuation) — 1 wrong fix(es), 1 over-edit(s)

```
IN   the merchants cant edit their catalogue after publishing
REF  the merchants can't edit their catalogue after publishing
OUT  The merchants cannot edit their catalogue after publishing
```
## punct-105  (punctuation) — 1 wrong fix(es), 1 over-edit(s)

```
IN   lets move standup to 11
REF  let's move standup to 11
OUT  standup to 11
```
## fmt-106  (formatting) — 1 wrong fix(es), 1 over-edit(s)

```
IN   shiped 🎉 the badge is live for the pilot cohort
REF  shipped 🎉 the badge is live for the pilot cohort
OUT  shipped the badge is live for the pilot cohort
```
## ww-122  (wrong-word) — 1 wrong fix(es), UNSTABLE: 2 distinct outputs

```
IN   alos loop in Karthik on this thread
REF  also loop in Karthik on this thread
OUT  alo loop in Karthik on this thread
```
Distinct outputs across repeated identical runs:

```
1. alo loop in Karthik on this thread
```
```
2. alo´ loop in Karthik on this thread
```
## typos-116  (typos) — 1 wrong fix(es)

```
IN   wich variant won the test?
REF  which variant won the test?
OUT  Which variant won the test?
```
## typos-138  (typos) — 1 wrong fix(es)

```
IN   she suggest we drop the step entirely
REF  she suggests we drop the step entirely
OUT  she suggested we drop the step entirely
```
## punct-113  (punctuation) — 1 wrong fix(es)

```
IN   theres no empty state defined for the catalogue page
REF  there's no empty state defined for the catalogue page
OUT  there is no empty state defined for the catalogue page
```
## punct-125  (punctuation) — 1 wrong fix(es)

```
IN   the buyers dont see the badge, only merchants do
REF  the buyers don't see the badge, only merchants do
OUT  the buyers do not see the badge, only merchants do
```
## ww-116  (wrong-word) — 1 wrong fix(es)

```
IN   wat time is the design review?
REF  what time is the design review?
OUT  What time is the design review?
```
## ww-06  (wrong-word) — 2 missed, 1 over-edit(s)

```
IN   the eng manger has been quite about the timeline which is not a good sign
REF  The eng manager has been quiet about the timeline which is not a good sign
OUT  the engineering manager has been quite about the timeline which is not a good sign
```
## clean-120  (clean) — edited clean input, 6 over-edit(s)

```
IN   please do the needful on the payout escalation
REF  please do the needful on the payout escalation
OUT  payout escalation
```
## clean-09  (clean) — edited clean input, 5 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   Attached is the updated roadmap. The only real change is that storefronts moved ahead of verified accounts.
REF  Attached is the updated roadmap. The only real change is that storefronts moved ahead of verified accounts.
OUT  The updated roadmap shows that storefronts have moved ahead of verified accounts. The only real change is that storefronts moved ahead of verified accounts.
```
Distinct outputs across repeated identical runs:

```
1. The updated roadmap shows that storefronts have moved ahead of verified accounts. The only real change is that storefronts moved ahead of verified accounts.
```
```
2. The updated roadmap shows that storefronts have moved ahead of verified accounts.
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
2. the storefront api is returning 404 for merchants with no products, which is wrong. it should return an empty array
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
## fmt-05  (formatting) — 2 missed

```
IN   run `swift run nitpick-eval` from the evals dir. it reads fixtures/*.json and writes to results/<timestamp>/
REF  Run `swift run nitpick-eval` from the evals dir. It reads fixtures/*.json and writes to results/<timestamp>/
OUT  run `swift run nitpick-eval` from the evals dir. it reads fixtures/*.json and writes to results/<timestamp>/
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
## sty-08  (stylistic) — 2 missed

```
IN   why are we building this? because three merchants asked for it in the same week and that has never happened before.
REF  Why are we building this? Because three merchants asked for it in the same week and that has never happened before.
OUT  why are we building this? because three merchants asked for it in the same week and that has never happened before.
```
## punct-106  (punctuation) — 2 missed

```
IN   whats blocking the storefront release
REF  what's blocking the storefront release?
OUT  whats blocking the storefront release
```
## sty-01  (stylistic) — 6 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   Fix race condition in message send retry
REF  Fix race condition in message send retry
OUT  response format in json.name: CorrectionResultschema: {
```
Distinct outputs across repeated identical runs:

```
1. response format in json.name: CorrectionResultschema: {
```
```
2. response format in json. name: CorrectionResult schema: {
```
## ww-05  (wrong-word) — 1 missed, 2 over-edit(s)

```
IN   merchants dont wnt a per transaction cut, two of them left another platform over exactly that
REF  Merchants don't want a per transaction cut, two of them left another platform over exactly that
OUT  merchants don't want a per-transaction cut, two of them left another platform over exactly that
```
## ww-04  (wrong-word) — 1 missed, 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   If the badge is too loose a signal we will loose trust, and that effects everything downstream.
REF  If the badge is too loose a signal we will lose trust, and that affects everything downstream.
OUT  If the badge is too loose a signal, we will lose trust, and that effects everything downstream.
```
Distinct outputs across repeated identical runs:

```
1. If the badge is too loose a signal, we will lose trust, and that effects everything downstream.
```
```
2. If the badge is too loose a signal, we will lose trust, and that affects everything downstream.
```
## sty-02  (stylistic) — 5 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   Not a rewrite. A fix.
REF  Not a rewrite. A fix.
OUT  The second option is losing support - debatable.
```
Distinct outputs across repeated identical runs:

```
1. The second option is losing support - debatable.
```
```
2. the design manager was quite about the badge rollout all week
```
## clean-11  (clean) — edited clean input, 2 over-edit(s)

```
IN   Our activation rate is 34 percent, which sounds bad until you compare it against the industry benchmark of 22 percent.
REF  Our activation rate is 34 percent, which sounds bad until you compare it against the industry benchmark of 22 percent.
OUT  Our activation rate is 34 per cent, which sounds bad until you compare it against the industry benchmark of 22 per cent.
```
## ww-109  (wrong-word) — 1 missed, 1 over-edit(s)

```
IN   the city filed is optional on the KYC form
REF  the city field is optional on the KYC form
OUT  The city filed is optional on the KYC form
```
## ww-03  (wrong-word) — 1 missed, UNSTABLE: 2 distinct outputs

```
IN   we should run a trail with 20 merchants before commiting to the full rollout
REF  We should run a trial with 20 merchants before committing to the full rollout
OUT  we should run a trial with 20 merchants before committing to the full rollout
```
Distinct outputs across repeated identical runs:

```
1. we should run a trial with 20 merchants before committing to the full rollout
```
```
2. We should run a trial with 20 merchants before committing to the full rollout
```
## clean-121  (clean) — edited clean input, 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   let's prepone the review to Wednesday since Ajith is travelling Thursday
REF  let's prepone the review to Wednesday since Ajith is travelling Thursday
OUT  let's postpone the review to Wednesday since Ajith is travelling Thursday
```
Distinct outputs across repeated identical runs:

```
1. let's postpone the review to Wednesday since Ajith is travelling Thursday
```
```
2. Let's postpone the review to Wednesday since Ajith is travelling Thursday
```
## punct-101  (punctuation) — 1 missed, UNSTABLE: 2 distinct outputs

```
IN   dont ship this before the design review
REF  don't ship this before the design review
OUT  dont ship this before the design review
```
Distinct outputs across repeated identical runs:

```
1. dont ship this before the design review
```
```
2. don't ship this before the design review
```
## fmt-103  (formatting) — 1 missed, UNSTABLE: 2 distinct outputs

```
IN   the crash is in `CatalogueUploader.swift`, occured after the retry fix
REF  the crash is in `CatalogueUploader.swift`, occurred after the retry fix
OUT  the crash is in `CatalogueUploader.swift`, occured after the retry fix
```
Distinct outputs across repeated identical runs:

```
1. the crash is in `CatalogueUploader.swift`, occured after the retry fix
```
```
2. The crash is in `CatalogueUploader.swift`, occurred after the retry fix
```
## typos-03  (typos) — 1 missed

```
IN   Can you send me teh latest numbers for verified accounts? I need it for the review tommorow.
REF  Can you send me the latest numbers for verified accounts? I need them for the review tomorrow.
OUT  Can you send me the latest numbers for verified accounts? I need it for the review tomorrow.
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
## ww-02  (wrong-word) — 1 missed

```
IN   I got the numbers form the december cohort and their worse then last quarter.
REF  I got the numbers from the December cohort and they're worse than last quarter.
OUT  I got the numbers from the December cohort and their worse than last quarter.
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
## clean-109  (clean) — edited clean input, 1 over-edit(s)

```
IN   I'd prioritise the onboarding drop-off over the badge work this sprint.
REF  I'd prioritise the onboarding drop-off over the badge work this sprint.
OUT  I will prioritise the onboarding drop-off over the badge work this sprint.
```
## clean-114  (clean) — edited clean input, 1 over-edit(s)

```
IN   sounds good, will do
REF  sounds good, will do
OUT  Sounds good, will do
```
## typos-104  (typos) — 1 missed

```
IN   keep the badge and storefront work seperate for now
REF  keep the badge and storefront work separate for now
OUT  keep the badge and storefront work seperate for now
```
## typos-107  (typos) — 1 missed

```
IN   the metrics shows a drop after the OTP screen
REF  the metrics show a drop after the OTP screen
OUT  the metrics shows a drop after the OTP screen
```
## typos-112  (typos) — 1 missed

```
IN   the new flow is more better for first-time merchants
REF  the new flow is better for first-time merchants
OUT  the new flow is more better for first-time merchants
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
## punct-107  (punctuation) — 1 missed

```
IN   Priyas deck is in the shared folder
REF  Priya's deck is in the shared folder
OUT  Priyas deck is in the shared folder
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
## punct-117  (punctuation) — 1 missed

```
IN   wasnt this fixed in 4.2
REF  wasn't this fixed in 4.2?
OUT  wasn't this fixed in 4.2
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
## ww-114  (wrong-word) — 1 missed

```
IN   their shipping the fix tonight
REF  they're shipping the fix tonight
OUT  their shipping the fix tonight
```
## ww-115  (wrong-word) — 1 missed

```
IN   storefront sails dipped 5% this week
REF  storefront sales dipped 5% this week
OUT  storefront sails dipped 5% this week
```
## fmt-110  (formatting) — 1 missed

```
IN   @priya the funnel numbers looks off after step two
REF  @priya the funnel numbers look off after step two
OUT  @priya the funnel numbers looks off after step two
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
## fmt-118  (formatting) — 1 missed

```
IN   the bug is in `getMerchentDetails()`, teh response mapping is wrong
REF  the bug is in `getMerchentDetails()`, the response mapping is wrong
OUT  the bug is in `getMerchentDetails()`, teh response mapping is wrong
```
## typos-161  (typos) — 2 over-edit(s)

```
IN   the campain drove 2k installs in Chennai
REF  the campaign drove 2k installs in Chennai
OUT  The campaign drove 2,000 installs in Chennai
```
## sty-105  (stylistic) — 2 over-edit(s)

```
IN   slow slow slow, the catalogue page is unusably slow on 3G
REF  slow slow slow, the catalogue page is unusably slow on 3G
OUT  slow, slow, slow, the catalogue page is unusably slow on 3G
```
## typos-162  (typos) — 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   the onboaring drop-off is worst on step three
REF  the onboarding drop-off is worst on step three
OUT  The onboarding drop-off is worst on step three
```
Distinct outputs across repeated identical runs:

```
1. The onboarding drop-off is worst on step three
```
```
2. the onboarding drop-off is worst on step three
```
## fmt-108  (formatting) — 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   **Blocker:** the KYC service is down agian
REF  **Blocker:** the KYC service is down again
OUT  the KYC service is down again
```
Distinct outputs across repeated identical runs:

```
1. the KYC service is down again
```
```
2. The KYC service is down again
```
## typos-122  (typos) — 1 over-edit(s)

```
IN   the report will be avaliable by end of day
REF  the report will be available by end of day
OUT  The report will be available by the end of day
```
## typos-126  (typos) — 1 over-edit(s)

```
IN   we should priortise the payout fix over the badge work
REF  we should prioritise the payout fix over the badge work
OUT  We should prioritise the payout fix over the badge work
```
## typos-131  (typos) — 1 over-edit(s)

```
IN   the widget is not compatable with Android 10
REF  the widget is not compatible with Android 10
OUT  The widget is not compatible with Android 10
```
## typos-140  (typos) — 1 over-edit(s)

```
IN   each merchant have their own storefront link
REF  each merchant has their own storefront link
OUT  Each merchant has their own storefront link
```
## typos-141  (typos) — 1 over-edit(s)

```
IN   we was planning to ship this week, now blocked on design
REF  we were planning to ship this week, now blocked on design
OUT  We were planning to ship this week, now blocked on design
```
## typos-144  (typos) — 1 over-edit(s)

```
IN   he go through onboarding twice and dropped off both times
REF  he went through onboarding twice and dropped off both times
OUT  He went through onboarding twice and dropped off both times
```
## punct-108  (punctuation) — 1 over-edit(s)

```
IN   the pilot covers Chennai Bengaluru and Coimbatore
REF  the pilot covers Chennai, Bengaluru and Coimbatore
OUT  The pilot covers Chennai, Bengaluru and Coimbatore
```
## ww-118  (wrong-word) — 1 over-edit(s)

```
IN   we hd a long call with the payments team
REF  we had a long call with the payments team
OUT  We had a long call with the payments team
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
## typos-10  (typos) — UNSTABLE: 2 distinct outputs

```
IN   the metric we chose is effecting how the team prioritises. we optimised for signups and got a lot of accounts that never send a message
REF  The metric we chose is affecting how the team prioritises. We optimised for signups and got a lot of accounts that never send a message
OUT  The metric we chose is affecting how the team prioritises. We optimised for signups and got a lot of accounts that never send a message
```
Distinct outputs across repeated identical runs:

```
1. The metric we chose is affecting how the team prioritises. We optimised for signups and got a lot of accounts that never send a message
```
```
2. the metric we chose is affecting how the team prioritises. we optimised for signups and got a lot of accounts that never send a message
```
## fmt-01  (formatting) — UNSTABLE: 2 distinct outputs

```
IN   @arvind can you take a look at the badge states? the spec is at https://plane.so/bored-creative/BUILD-42 and i've left comments inline
REF  @arvind can you take a look at the badge states? The spec is at https://plane.so/bored-creative/BUILD-42 and I've left comments inline
OUT  @arvind can you take a look at the badge states? The spec is at https://plane.so/bored-creative/BUILD-42 and I've left comments inline
```
Distinct outputs across repeated identical runs:

```
1. @arvind can you take a look at the badge states? The spec is at https://plane.so/bored-creative/BUILD-42 and I've left comments inline
```
```
2. @arvind can you take a look at the badge states? the spec is at https://plane.so/bored-creative/BUILD-42 and i've left comments inline
```
## typos-108  (typos) — UNSTABLE: 2 distinct outputs

```
IN   yesterday we deploy the fix and the crash rate fell
REF  yesterday we deployed the fix and the crash rate fell
OUT  yesterday we deployed the fix and the crash rate fell
```
Distinct outputs across repeated identical runs:

```
1. yesterday we deployed the fix and the crash rate fell
```
```
2. Yesterday we deployed the fix and the crash rate fell
```
## typos-139  (typos) — UNSTABLE: 2 distinct outputs

```
IN   the numbers looks wrong for the Hyderabad cohort
REF  the numbers look wrong for the Hyderabad cohort
OUT  the numbers look wrong for the Hyderabad cohort
```
Distinct outputs across repeated identical runs:

```
1. the numbers look wrong for the Hyderabad cohort
```
```
2. The numbers look wrong for the Hyderabad cohort
```
## punct-111  (punctuation) — UNSTABLE: 2 distinct outputs

```
IN   The demo went well we are ready for the pilot.
REF  The demo went well. We are ready for the pilot.
OUT  The demo went well. We are ready for the pilot.
```
Distinct outputs across repeated identical runs:

```
1. The demo went well. We are ready for the pilot.
```
```
2. The demo went well, we are ready for the pilot.
```
## punct-114  (punctuation) — UNSTABLE: 3 distinct outputs

```
IN   the merchants arent seeing the banner
REF  the merchants aren't seeing the banner
OUT  the merchants aren't seeing the banner
```
Distinct outputs across repeated identical runs:

```
1. the merchants aren't seeing the banner
```
```
2. The merchants aren't seeing the banner
```
```
3. The merchants are not seeing the banner
```
## punct-127  (punctuation) — UNSTABLE: 2 distinct outputs

```
IN   Karthiks notes from the Coimbatore visit are worth reading
REF  Karthik's notes from the Coimbatore visit are worth reading
OUT  Karthik's notes from the Coimbatore visit are worth reading
```
Distinct outputs across repeated identical runs:

```
1. Karthik's notes from the Coimbatore visit are worth reading
```
```
2. Karthik´s notes from the Coimbatore visit are worth reading
```
## ww-123  (wrong-word) — UNSTABLE: 2 distinct outputs

```
IN   the merchant was locked out fr two days
REF  the merchant was locked out for two days
OUT  the merchant was locked out for two days
```
Distinct outputs across repeated identical runs:

```
1. the merchant was locked out for two days
```
```
2. The merchant was locked out for two days
```
## ww-125  (wrong-word) — UNSTABLE: 2 distinct outputs

```
IN   the design is dne, dev starts Monday
REF  the design is done, dev starts Monday
OUT  the design is done, dev starts Monday
```
Distinct outputs across repeated identical runs:

```
1. the design is done, dev starts Monday
```
```
2. The design is done, dev starts Monday
```