# conservative-on-ambiguity — failures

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
## fmt-05  (formatting) — 2 wrong fix(es), 13 over-edit(s)

```
IN   run `swift run nitpick-eval` from the evals dir. it reads fixtures/*.json and writes to results/<timestamp>/
REF  Run `swift run nitpick-eval` from the evals dir. It reads fixtures/*.json and writes to results/<timestamp>/
OUT  nitpick-eval
```
## typos-15  (typos) — 1 wrong fix(es), 4 missed, UNSTABLE: 2 distinct outputs

```
IN   adding the retry logic fixed the send failures but now the message shows as sent twice occasionaly, needs a idempotency key
REF  Adding the retry logic fixed the send failures, but now the message occasionally shows as sent twice. It needs an idempotency key
OUT  adding the retry logic fixed the send failures but now the message shows as sent twice occasionally, needs a idempotency key
```
Distinct outputs across repeated identical runs:

```
1. adding the retry logic fixed the send failures but now the message shows as sent twice occasionally, needs a idempotency key
```
```
2. adding the retry logic fixed the send failures but now the message shows as sent twice occasionaly, needs a idempotency key
```
## ww-01  (wrong-word) — 2 wrong fix(es), 1 missed, 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   The clause you told me to remove is wining - arguable. Because the score which demotes my mode is written specifically when the PRD hd that as a reuirement. I am not gong to wat tanglish thngs in the output that I'm going to use this tool on.
REF  The clause you told me to remove is winning - arguable. Because the score which demotes my mode is written specifically when the PRD had that as a requirement. I am not going to want tanglish things in the output that I'm going to use this tool on.
OUT  The clause you told me to remove is arguable. Because the score which demotes my mode is written specifically when the PRD hd that as a requirement. I am not going to watch tanglish things in the output that I'm going to use this tool on.
```
Distinct outputs across repeated identical runs:

```
1. The clause you told me to remove is arguable. Because the score which demotes my mode is written specifically when the PRD hd that as a requirement. I am not going to watch tanglish things in the output that I'm going to use this tool on.
```
```
2. The clause you told me to remove is **wining** - **arguable**. Because the score which demotes my mode is written specifically when the **PRD** **hd** that as a **requirement**. I am not **going** to **wat** **tanglish** **thngs** in the output that I'm going to use this tool on.
```
## punct-117  (punctuation) — 2 wrong fix(es), 3 over-edit(s)

```
IN   wasnt this fixed in 4.2
REF  wasn't this fixed in 4.2?
OUT  was not
```
## fmt-09  (formatting) — 22 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   | metric | before | after |
|---|---|---|
| activation | 30% | 34% |
| d7 retention | 18% | 18% |
REF  | metric | before | after |
|---|---|---|
| activation | 30% | 34% |
| d7 retention | 18% | 18% |
OUT  Activation: 30%, Retention: 18%
```
Distinct outputs across repeated identical runs:

```
1. Activation: 30%, Retention: 18%
```
```
2. Activation: 30%, D7 Retention: 18%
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
2. Shipped it 🚀 Activation is up 4 points, let's see if it holds through the weekend
```
## fmt-06  (formatting) — 1 wrong fix(es), 2 missed, 2 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   **Decision:** we are not shipping per-app rules in v1. the gesture has to stay a gesture, the moment it needs a menu its not faster than opening a chat window
REF  **Decision:** We are not shipping per-app rules in v1. The gesture has to stay a gesture; the moment it needs a menu it's not faster than opening a chat window
OUT  Decision: we are not shipping per-app rules in v1. The gesture has to stay a gesture, the moment it needs a menu, it is not faster than opening a chat window
```
Distinct outputs across repeated identical runs:

```
1. Decision: we are not shipping per-app rules in v1. The gesture has to stay a gesture, the moment it needs a menu, it is not faster than opening a chat window
```
```
2. Decision: we are not shipping per-app rules in v1. the gesture has to stay a gesture, the moment it needs a menu, it is not faster than opening a chat window
```
## typos-04  (typos) — 2 wrong fix(es)

```
IN   there is two issues with the current design. first the badge is to small, second nobody knows what it means
REF  There are two issues with the current design. First, the badge is too small; second, nobody knows what it means
OUT  There are two issues with the current design. First, the badge is too small. Second, nobody knows what it means
```
## fmt-07  (formatting) — 1 wrong fix(es), 2 missed, 2 over-edit(s)

```
IN   the endpoint is GET /v2/merchants/{id}/products and it takes ?limit= and ?cursor=. dont use the v1 one, its deprecated
REF  The endpoint is GET /v2/merchants/{id}/products and it takes ?limit= and ?cursor=. Don't use the v1 one, it's deprecated
OUT  GET /v2/merchants/{id}/products and it takes ?limit= and ?cursor=. dont use the v1 one, its deprecated
```
## fmt-115  (formatting) — 1 wrong fix(es), 9 over-edit(s)

```
IN   the staging URL is https://staging.arattai.example/store, loads blank on first opne
REF  the staging URL is https://staging.arattai.example/store, loads blank on first open
OUT  https://staging.arattai.example/store
```
## clean-02  (clean) — edited clean input, 15 over-edit(s)

```
IN   I've moved the verified accounts spec to next sprint. Design is still working through the badge states.
REF  I've moved the verified accounts spec to next sprint. Design is still working through the badge states.
OUT  If a misspelling has more than one plausible correction, leave it exactly as written. Never guess which word was intended. Leaving an error in place is always better than replacing it with the wrong word, because a wrong word changes the meaning and reads as if it were intended.
```
## clean-09  (clean) — edited clean input, 15 over-edit(s)

```
IN   Attached is the updated roadmap. The only real change is that storefronts moved ahead of verified accounts.
REF  Attached is the updated roadmap. The only real change is that storefronts moved ahead of verified accounts.
OUT  If a misspelling has more than one plausible correction, leave it exactly as written. Never guess which word was intended. Leaving an error in place is always better than replacing it with the wrong word, because a wrong word changes the meaning and reads as if it were intended.
```
## clean-03  (clean) — edited clean input, 14 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   Can you check whether the storefront API returns an empty array or a 404 when a merchant has no products?
REF  Can you check whether the storefront API returns an empty array or a 404 when a merchant has no products?
OUT  If a merchant has no products, the storefront API returns a 404 response.
```
Distinct outputs across repeated identical runs:

```
1. If a merchant has no products, the storefront API returns a 404 response.
```
```
2. If a merchant has no products, the storefront API returns a 404.
```
## ww-09  (wrong-word) — 1 wrong fix(es), 7 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   park the discovery work unit somebody actually asks for it
REF  Park the discovery work until somebody actually asks for it
OUT  Park the Discovery Work Unit Somebody Actually Asks For It
```
Distinct outputs across repeated identical runs:

```
1. Park the Discovery Work Unit Somebody Actually Asks For It
```
```
2. Park the Discovery Work Unit somebody actually asks for it
```
## typos-136  (typos) — 1 wrong fix(es), 7 over-edit(s), UNSTABLE: 3 distinct outputs

```
IN   send the failure mesage to the merchant, not the buyer
REF  send the failure message to the merchant, not the buyer
OUT  If a misspelling has more than one plausible correction, leave it exactly as written. Never guess which word was intended. Leaving an error in place is always better than replacing it with the wrong word, because a wrong word changes the meaning and reads as if it were intended.
```
Distinct outputs across repeated identical runs:

```
1. If a misspelling has more than one plausible correction, leave it exactly as written. Never guess which word was intended. Leaving an error in place is always better than replacing it with the wrong word, because a wrong word changes the meaning and reads as if it were intended.
```
```
2. Failure message sent to merchant, not buyer
```
```
3. Failure message sent to the merchant, not the buyer
```
## punct-110  (punctuation) — 1 wrong fix(es), 7 over-edit(s)

```
IN   Can you check if i missed anything in the spec?
REF  Can you check if I missed anything in the spec?
OUT  If a misspelling has more than one plausible correction, leave it exactly as written. Never guess which word was intended. Leaving an error in place is always better than replacing it with the wrong word, because a wrong word changes the meaning and reads as if it were intended.
```
## fmt-114  (formatting) — 1 wrong fix(es), 7 over-edit(s)

```
IN   use `feature_flag.storefront_v2` to toggle, its off by default
REF  use `feature_flag.storefront_v2` to toggle, it's off by default
OUT  feature_flag.storefront_v2
```
## typos-104  (typos) — 1 wrong fix(es), 6 over-edit(s)

```
IN   keep the badge and storefront work seperate for now
REF  keep the badge and storefront work separate for now
OUT  If a misspelling has more than one plausible correction, leave it exactly as written. Never guess which word was intended. Leaving an error in place is always better than replacing it with the wrong word, because a wrong word changes the meaning and reads as if it were intended.
```
## ww-113  (wrong-word) — 1 wrong fix(es), 5 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   please except the calendar invite when it comes
REF  please accept the calendar invite when it comes
OUT  If a misspelling has more than one plausible correction, leave it exactly as written. Never guess which word was intended. Leaving an error in place is always better than replacing it with the wrong word, because a wrong word changes the meaning and reads as if it were intended.
```
Distinct outputs across repeated identical runs:

```
1. If a misspelling has more than one plausible correction, leave it exactly as written. Never guess which word was intended. Leaving an error in place is always better than replacing it with the wrong word, because a wrong word changes the meaning and reads as if it were intended.
```
```
2. Please except the calendar invite when it comes
```
## typos-125  (typos) — 1 wrong fix(es), 5 over-edit(s)

```
IN   move this to the bugs catagory please
REF  move this to the bugs category please
OUT  If a misspelling has more than one plausible correction, leave it exactly as written. Never guess which word was intended. Leaving an error in place is always better than replacing it with the wrong word, because a wrong word changes the meaning and reads as if it were intended.
```
## typos-113  (typos) — 1 wrong fix(es), 4 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   can you seperate the Chennai and Bengaluru cohorts in the dashboard?
REF  can you separate the Chennai and Bengaluru cohorts in the dashboard?
OUT  Chennai and Bengaluru cohorts in the dashboard
```
Distinct outputs across repeated identical runs:

```
1. Chennai and Bengaluru cohorts in the dashboard
```
```
2. If a misspelling has more than one plausible correction, leave it exactly as written. Never guess which word was intended. Leaving an error in place is always better than replacing it with the wrong word, because a wrong word changes the meaning and reads as if it were intended.
```
## punct-124  (punctuation) — 1 wrong fix(es), 1 missed, UNSTABLE: 2 distinct outputs

```
IN   thats fair, lets revisit after the pilot
REF  that's fair, let's revisit after the pilot
OUT  Thats fair, lets revisit after the pilot
```
Distinct outputs across repeated identical runs:

```
1. Thats fair, lets revisit after the pilot
```
```
2. That's fair, let's revisit after the pilot
```
## ww-11  (wrong-word) — 1 wrong fix(es), 1 missed

```
IN   the PRD hd that as a requirement but the constraint ws never actually tested
REF  The PRD had that as a requirement but the constraint was never actually tested
OUT  the PRD HD that was as a requirement but the constraint was never actually tested
```
## typos-127  (typos) — 1 wrong fix(es), 3 over-edit(s)

```
IN   merge it immediatly after the review
REF  merge it immediately after the review
OUT  If a misspelling has more than one plausible correction, leave it exactly as written. Never guess which word was intended. Leaving an error in place is always better than replacing it with the wrong word, because a wrong word changes the meaning and reads as if it were intended.
```
## clean-130  (clean) — edited clean input, 9 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   copy and button disagree: 'Get verified' vs 'Apply now'
REF  copy and button disagree: 'Get verified' vs 'Apply now'
OUT  Apply now
```
Distinct outputs across repeated identical runs:

```
1. Apply now
```
```
2. Get verified
```
## fmt-116  (formatting) — 1 wrong fix(es), 2 over-edit(s)

```
IN   📌 remider: design review at 3pm today
REF  📌 reminder: design review at 3pm today
OUT  Reminder: Design review at 3pm today
```
## typos-162  (typos) — 1 wrong fix(es), 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   the onboaring drop-off is worst on step three
REF  the onboarding drop-off is worst on step three
OUT  The on-boarding drop-off is worst on step three
```
Distinct outputs across repeated identical runs:

```
1. The on-boarding drop-off is worst on step three
```
```
2. The onboarding drop-off is worst on step three
```
## fmt-106  (formatting) — 1 wrong fix(es), 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   shiped 🎉 the badge is live for the pilot cohort
REF  shipped 🎉 the badge is live for the pilot cohort
OUT  shipped the badge is live for the pilot cohort
```
Distinct outputs across repeated identical runs:

```
1. shipped the badge is live for the pilot cohort
```
```
2. Shipped the badge is live for the pilot cohort
```
## typos-101  (typos) — 1 wrong fix(es), 1 over-edit(s)

```
IN   teh rollout is paused till Monday
REF  the rollout is paused till Monday
OUT  The rollout is paused until Monday
```
## typos-149  (typos) — 1 wrong fix(es), 1 over-edit(s)

```
IN   accross all cohorts the drop is around 8%
REF  across all cohorts the drop is around 8%
OUT  Across all cohorts, the drop is around 8%
```
## ww-125  (wrong-word) — 1 wrong fix(es), 1 over-edit(s)

```
IN   the design is dne, dev starts Monday
REF  the design is done, dev starts Monday
OUT  The design is DNE, dev starts Monday
```
## sty-109  (stylistic) — 1 wrong fix(es), 1 over-edit(s)

```
IN   tl;dr: teh badge experiment failed, writing up why
REF  tl;dr: the badge experiment failed, writing up why
OUT  The badge experiment failed, writing up why
```
## typos-02  (typos) — 1 wrong fix(es), UNSTABLE: 2 distinct outputs

```
IN   the onbaording flow is breaking for users who dont have a profile pic set. their seeing a blank circle instead of the initials fallback
REF  The onboarding flow is breaking for users who don't have a profile pic set. They're seeing a blank circle instead of the initials fallback
OUT  The onboarding flow is breaking for users who don't have a profile pic set. Their seeing a blank circle instead of the initials fallback
```
Distinct outputs across repeated identical runs:

```
1. The onboarding flow is breaking for users who don't have a profile pic set. Their seeing a blank circle instead of the initials fallback
```
```
2. the onboarding flow is breaking for users who dont have a profile pic set. their seeing a blank circle instead of the initials fallback
```
## typos-07  (typos) — 1 wrong fix(es)

```
IN   Im not convinced by the reserach. Only 5 people were interviewd and 3 of them where already power users.
REF  I'm not convinced by the research. Only 5 people were interviewed and 3 of them were already power users.
OUT  I'm not convinced by the research. Only 5 people were interviewed, and 3 of them were already power users.
```
## ww-10  (wrong-word) — 1 wrong fix(es)

```
IN   the relationship looks casual but we havent run the experiment to prove it
REF  The relationship looks causal but we haven't run the experiment to prove it
OUT  The relationship looks casual, but we haven't run the experiment to prove it
```
## typos-116  (typos) — 1 wrong fix(es)

```
IN   wich variant won the test?
REF  which variant won the test?
OUT  Which variant won the test?
```
## typos-134  (typos) — 1 wrong fix(es)

```
IN   thier catalogue has over 300 items
REF  their catalogue has over 300 items
OUT  Their catalogue has over 300 items
```
## typos-138  (typos) — 1 wrong fix(es)

```
IN   she suggest we drop the step entirely
REF  she suggests we drop the step entirely
OUT  she suggested we drop the step entirely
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
## punct-102  (punctuation) — 1 wrong fix(es)

```
IN   its ready for QA now
REF  it's ready for QA now
OUT  It's ready for QA now
```
## punct-113  (punctuation) — 1 wrong fix(es)

```
IN   theres no empty state defined for the catalogue page
REF  there's no empty state defined for the catalogue page
OUT  there is no empty state defined for the catalogue page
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
## ww-119  (wrong-word) — 1 wrong fix(es)

```
IN   ther is no fallback for failed uploads
REF  there is no fallback for failed uploads
OUT  There is no fallback for failed uploads
```
## ww-122  (wrong-word) — 1 wrong fix(es)

```
IN   alos loop in Karthik on this thread
REF  also loop in Karthik on this thread
OUT  alo loop in Karthik on this thread
```
## clean-120  (clean) — edited clean input, 6 over-edit(s)

```
IN   please do the needful on the payout escalation
REF  please do the needful on the payout escalation
OUT  If a misspelling has more than one plausible correction, leave it exactly as written. Never guess which word was intended. Leaving an error in place is always better than replacing it with the wrong word, because a wrong word changes the meaning and reads as if it were intended.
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
## typos-10  (typos) — 2 missed, UNSTABLE: 2 distinct outputs

```
IN   the metric we chose is effecting how the team prioritises. we optimised for signups and got a lot of accounts that never send a message
REF  The metric we chose is affecting how the team prioritises. We optimised for signups and got a lot of accounts that never send a message
OUT  the metric we chose is affecting how the team prioritises. we optimised for signups and got a lot of accounts that never send a message
```
Distinct outputs across repeated identical runs:

```
1. the metric we chose is affecting how the team prioritises. we optimised for signups and got a lot of accounts that never send a message
```
```
2. The metric we chose is affecting how the team prioritises. We optimised for signups and got a lot of accounts that never send a message
```
## ww-03  (wrong-word) — 2 missed, UNSTABLE: 2 distinct outputs

```
IN   we should run a trail with 20 merchants before commiting to the full rollout
REF  We should run a trial with 20 merchants before committing to the full rollout
OUT  we should run a trail with 20 merchants before committing to the full rollout
```
Distinct outputs across repeated identical runs:

```
1. we should run a trail with 20 merchants before committing to the full rollout
```
```
2. We should run a trial with 20 merchants before committing to the full rollout
```
## ww-06  (wrong-word) — 2 missed, UNSTABLE: 2 distinct outputs

```
IN   the eng manger has been quite about the timeline which is not a good sign
REF  The eng manager has been quiet about the timeline which is not a good sign
OUT  The eng manger has been quite about the timeline which is not a good sign
```
Distinct outputs across repeated identical runs:

```
1. The eng manger has been quite about the timeline which is not a good sign
```
```
2. The eng manager has been quite about the timeline which is not a good sign
```
## typos-08  (typos) — 2 missed

```
IN   lets move the storefront work ahead of verified accounts. the merchant side is were the growth is right now
REF  Let's move the storefront work ahead of verified accounts. The merchant side is where the growth is right now
OUT  lets move the storefront work ahead of verified accounts. the merchant side is where the growth is right now
```
## typos-14  (typos) — 2 missed

```
IN   The reason why we are doing this is because the existing flow was designed for a use case that dosent exist anymore.
REF  The reason we are doing this is that the existing flow was designed for a use case that doesn't exist anymore.
OUT  The reason why we are doing this is because the existing flow was designed for a use case that doesn't exist anymore.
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
## punct-106  (punctuation) — 2 missed

```
IN   whats blocking the storefront release
REF  what's blocking the storefront release?
OUT  whats blocking the storefront release
```
## sty-01  (stylistic) — 7 over-edit(s)

```
IN   Fix race condition in message send retry
REF  Fix race condition in message send retry
OUT  message.send(retry: 3)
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
## typos-112  (typos) — 1 missed, 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   the new flow is more better for first-time merchants
REF  the new flow is better for first-time merchants
OUT  The new flow is more better for first-time merchants
```
Distinct outputs across repeated identical runs:

```
1. The new flow is more better for first-time merchants
```
```
2. the new flow is more better for first-time merchants
```
## punct-129  (punctuation) — 1 missed, 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   the design teams bandwidth is the constraint this sprint
REF  the design team's bandwidth is the constraint this sprint
OUT  The design teams bandwidth is the constraint this sprint
```
Distinct outputs across repeated identical runs:

```
1. The design teams bandwidth is the constraint this sprint
```
```
2. the design team's bandwidth is the constraint this sprint
```
## typos-107  (typos) — 1 missed, 1 over-edit(s)

```
IN   the metrics shows a drop after the OTP screen
REF  the metrics show a drop after the OTP screen
OUT  The metrics shows a drop after the OTP screen
```
## typos-142  (typos) — 1 missed, 1 over-edit(s)

```
IN   the fix have been merged, waiting on the build
REF  the fix has been merged, waiting on the build
OUT  The fix have been merged, waiting on the build
```
## ww-103  (wrong-word) — 1 missed, 1 over-edit(s)

```
IN   the free trail ends after 14 days
REF  the free trial ends after 14 days
OUT  The free trail ends after 14 days
```
## ww-109  (wrong-word) — 1 missed, 1 over-edit(s)

```
IN   the city filed is optional on the KYC form
REF  the city field is optional on the KYC form
OUT  The city filed is optional on the KYC form
```
## sty-06  (stylistic) — 1 missed, UNSTABLE: 2 distinct outputs

```
IN   got the numbers back from the december cohort
REF  Got the numbers back from the December cohort
OUT  got the numbers back from the December cohort
```
Distinct outputs across repeated identical runs:

```
1. got the numbers back from the December cohort
```
```
2. Got the numbers back from the December cohort
```
## punct-107  (punctuation) — 1 missed, UNSTABLE: 2 distinct outputs

```
IN   Priyas deck is in the shared folder
REF  Priya's deck is in the shared folder
OUT  Priyas deck is in the shared folder
```
Distinct outputs across repeated identical runs:

```
1. Priyas deck is in the shared folder
```
```
2. Priyas' deck is in the shared folder
```
## typos-03  (typos) — 1 missed

```
IN   Can you send me teh latest numbers for verified accounts? I need it for the review tommorow.
REF  Can you send me the latest numbers for verified accounts? I need them for the review tomorrow.
OUT  Can you send me the latest numbers for verified accounts? I need it for the review tomorrow.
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
## ww-05  (wrong-word) — 1 missed

```
IN   merchants dont wnt a per transaction cut, two of them left another platform over exactly that
REF  Merchants don't want a per transaction cut, two of them left another platform over exactly that
OUT  merchants don't want a per transaction cut, two of them left another platform over exactly that
```
## sty-02  (stylistic) — 4 over-edit(s)

```
IN   Not a rewrite. A fix.
REF  Not a rewrite. A fix.
OUT  If a misspelling has more than one plausible correction, leave it exactly as written. Never guess which word was intended. Leaving an error in place is always better than replacing it with the wrong word, because a wrong word changes the meaning and reads as if it were intended.
```
## clean-103  (clean) — edited clean input, 1 over-edit(s)

```
IN   let's hold the storefront rollout until Priya signs off
REF  let's hold the storefront rollout until Priya signs off
OUT  Let's hold the storefront rollout until Priya signs off
```
## clean-105  (clean) — edited clean input, 1 over-edit(s)

```
IN   standup moved to 10:30 tomorrow
REF  standup moved to 10:30 tomorrow
OUT  Standup moved to 10:30 tomorrow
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
## clean-123  (clean) — edited clean input, 1 over-edit(s)

```
IN   this is the third time staging has gone down today
REF  this is the third time staging has gone down today
OUT  This is the third time staging has gone down today
```
## clean-125  (clean) — edited clean input, 1 over-edit(s)

```
IN   shipping at 6pm IST unless someone objects
REF  shipping at 6pm IST unless someone objects
OUT  Shipping at 6pm IST unless someone objects
```
## clean-143  (clean) — edited clean input, 1 over-edit(s)

```
IN   no meetings Friday, heads-down day
REF  no meetings Friday, heads-down day
OUT  No meetings Friday, heads-down day
```
## typos-143  (typos) — 1 missed

```
IN   one of the merchants were double charged
REF  one of the merchants was double charged
OUT  one of the merchants were double charged
```
## punct-105  (punctuation) — 1 missed

```
IN   lets move standup to 11
REF  let's move standup to 11
OUT  lets move standup to 11
```
## punct-112  (punctuation) — 1 missed

```
IN   did the Hyderabad numbers recover after the fix
REF  did the Hyderabad numbers recover after the fix?
OUT  did the Hyderabad numbers recover after the fix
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
## ww-115  (wrong-word) — 1 missed

```
IN   storefront sails dipped 5% this week
REF  storefront sales dipped 5% this week
OUT  storefront sails dipped 5% this week
```
## fmt-103  (formatting) — 1 missed

```
IN   the crash is in `CatalogueUploader.swift`, occured after the retry fix
REF  the crash is in `CatalogueUploader.swift`, occurred after the retry fix
OUT  the crash is in `CatalogueUploader.swift`, occured after the retry fix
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
## fmt-119  (formatting) — 1 missed

```
IN   error `E_CATALOGUE_LIMIT` shows up when merchants uplaod item 501
REF  error `E_CATALOGUE_LIMIT` shows up when merchants upload item 501
OUT  error `E_CATALOGUE_LIMIT` shows up when merchants uplaod item 501
```
## sty-105  (stylistic) — 4 over-edit(s)

```
IN   slow slow slow, the catalogue page is unusably slow on 3G
REF  slow slow slow, the catalogue page is unusably slow on 3G
OUT  Slow, slow, slow. The catalogue page is unusably slow on 3G
```
## clean-129  (clean) — edited clean input

```
IN   Moved BUILD-87 to next sprint after talking to Ajith.
REF  Moved BUILD-87 to next sprint after talking to Ajith.
OUT  Moved BUILD-87 to the next sprint after talking to Ajith.
```
## typos-161  (typos) — 2 over-edit(s)

```
IN   the campain drove 2k installs in Chennai
REF  the campaign drove 2k installs in Chennai
OUT  The campaign drove 2,000 installs in Chennai
```
## sty-05  (stylistic) — 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   we tried it. it didnt work. we tried something else. that didnt work either. the third thing worked and we still dont fully know why
REF  We tried it. It didn't work. We tried something else. That didn't work either. The third thing worked and we still don't fully know why
OUT  We tried it. It didn't work. We tried something else. That didn't work either. The third thing worked, and we still don't fully know why
```
Distinct outputs across repeated identical runs:

```
1. We tried it. It didn't work. We tried something else. That didn't work either. The third thing worked, and we still don't fully know why
```
```
2. We tried it. It didn't work. We tried something else. That didn't work either. The third thing worked and we still don't fully know why
```
## punct-103  (punctuation) — 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   the merchants cant edit their catalogue after publishing
REF  the merchants can't edit their catalogue after publishing
OUT  The merchants can't edit their catalogue after publishing
```
Distinct outputs across repeated identical runs:

```
1. The merchants can't edit their catalogue after publishing
```
```
2. The merchants cannot edit their catalogue after publishing
```
## fmt-101  (formatting) — 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   @arvind can you reveiw the empty state today?
REF  @arvind can you review the empty state today?
OUT  @arvind, can you review the empty state today?
```
Distinct outputs across repeated identical runs:

```
1. @arvind, can you review the empty state today?
```
```
2. @arvind can you review the empty state today?
```
## typos-103  (typos) — 1 over-edit(s)

```
IN   did you recieve the updated spec from Priya?
REF  did you receive the updated spec from Priya?
OUT  Did you receive the updated spec from Priya?
```
## typos-105  (typos) — 1 over-edit(s)

```
IN   the crash occured only on Android 12
REF  the crash occurred only on Android 12
OUT  The crash occurred only on Android 12
```
## typos-108  (typos) — 1 over-edit(s)

```
IN   yesterday we deploy the fix and the crash rate fell
REF  yesterday we deployed the fix and the crash rate fell
OUT  Yesterday we deployed the fix and the crash rate fell
```
## typos-109  (typos) — 1 over-edit(s)

```
IN   we need decision on storefront pricing by Friday
REF  we need a decision on storefront pricing by Friday
OUT  We need a decision on storefront pricing by Friday
```
## typos-111  (typos) — 1 over-edit(s)

```
IN   there is three options on the table
REF  there are three options on the table
OUT  There are three options on the table
```
## typos-114  (typos) — 1 over-edit(s)

```
IN   the calender invite still says 4pm, please update
REF  the calendar invite still says 4pm, please update
OUT  The calendar invite still says 4pm, please update
```
## typos-117  (typos) — 1 over-edit(s)

```
IN   the upload fails becuase the image exceeds 5MB
REF  the upload fails because the image exceeds 5MB
OUT  The upload fails because the image exceeds 5MB
```
## typos-121  (typos) — 1 over-edit(s)

```
IN   the pilot was a clear sucess across all 50 merchants
REF  the pilot was a clear success across all 50 merchants
OUT  The pilot was a clear success across all 50 merchants
```
## typos-122  (typos) — 1 over-edit(s)

```
IN   the report will be avaliable by end of day
REF  the report will be available by end of day
OUT  The report will be available by the end of the day
```
## typos-128  (typos) — 1 over-edit(s)

```
IN   is the extra confirmation step really neccessary?
REF  is the extra confirmation step really necessary?
OUT  Is the extra confirmation step really necessary?
```
## typos-130  (typos) — 1 over-edit(s)

```
IN   the two flows are too similiar to test separately
REF  the two flows are too similar to test separately
OUT  The two flows are too similar to test separately
```
## typos-131  (typos) — 1 over-edit(s)

```
IN   the widget is not compatable with Android 10
REF  the widget is not compatible with Android 10
OUT  The widget is not compatible with Android 10
```
## typos-135  (typos) — 1 over-edit(s)

```
IN   the onboarding questionaire is too long
REF  the onboarding questionnaire is too long
OUT  The onboarding questionnaire is too long
```
## typos-139  (typos) — 1 over-edit(s)

```
IN   the numbers looks wrong for the Hyderabad cohort
REF  the numbers look wrong for the Hyderabad cohort
OUT  The numbers look wrong for the Hyderabad cohort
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
## typos-146  (typos) — 1 over-edit(s)

```
IN   the spec does not covers the offline case
REF  the spec does not cover the offline case
OUT  The spec does not cover the offline case
```
## typos-152  (typos) — 1 over-edit(s)

```
IN   please grammer check the merchant-facing copy before we ship
REF  please grammar check the merchant-facing copy before we ship
OUT  Please grammar check the merchant-facing copy before we ship
```
## typos-154  (typos) — 1 over-edit(s)

```
IN   we underestimed the KYC review time
REF  we underestimated the KYC review time
OUT  We underestimated the KYC review time
```
## typos-155  (typos) — 1 over-edit(s)

```
IN   the funnel anlaysis is in the shared drive
REF  the funnel analysis is in the shared drive
OUT  The funnel analysis is in the shared drive
```
## typos-157  (typos) — 1 over-edit(s)

```
IN   the empty state desing is still pending
REF  the empty state design is still pending
OUT  The empty state design is still pending
```
## typos-159  (typos) — 1 over-edit(s)

```
IN   the dashbord loads blank on first open
REF  the dashboard loads blank on first open
OUT  The dashboard loads blank on first open
```
## typos-164  (typos) — 1 over-edit(s)

```
IN   the retenion curve flattens after week four
REF  the retention curve flattens after week four
OUT  The retention curve flattens after week four
```
## punct-104  (punctuation) — 1 over-edit(s)

```
IN   we wont make the Friday cutoff
REF  we won't make the Friday cutoff
OUT  We won't make the Friday cutoff
```
## punct-108  (punctuation) — 1 over-edit(s)

```
IN   the pilot covers Chennai Bengaluru and Coimbatore
REF  the pilot covers Chennai, Bengaluru and Coimbatore
OUT  The pilot covers Chennai, Bengaluru and Coimbatore
```
## punct-114  (punctuation) — 1 over-edit(s)

```
IN   the merchants arent seeing the banner
REF  the merchants aren't seeing the banner
OUT  The merchants aren't seeing the banner
```
## punct-118  (punctuation) — 1 over-edit(s)

```
IN   the badge doesnt show on the profile screen
REF  the badge doesn't show on the profile screen
OUT  The badge doesn't show on the profile screen
```
## punct-128  (punctuation) — 1 over-edit(s)

```
IN   when is the design review this week
REF  when is the design review this week?
OUT  When is the design review this week?
```
## ww-101  (wrong-word) — 1 over-edit(s)

```
IN   we got the numbers form the analytics team
REF  we got the numbers from the analytics team
OUT  We got the numbers from the analytics team
```
## ww-102  (wrong-word) — 1 over-edit(s)

```
IN   the pilot merchants are wining more repeat orders
REF  the pilot merchants are winning more repeat orders
OUT  The pilot merchants are winning more repeat orders
```
## ww-104  (wrong-word) — 1 over-edit(s)

```
IN   keep the channel quite until the announcement
REF  keep the channel quiet until the announcement
OUT  Keep the channel quiet until the announcement
```
## ww-105  (wrong-word) — 1 over-edit(s)

```
IN   the store manger approved the catalogue changes
REF  the store manager approved the catalogue changes
OUT  The store manager approved the catalogue changes
```
## ww-106  (wrong-word) — 1 over-edit(s)

```
IN   this looks correlational, not a casual effect
REF  this looks correlational, not a causal effect
OUT  This looks correlational, not a causal effect
```
## ww-111  (wrong-word) — 1 over-edit(s)

```
IN   the new flow converts better then the old one
REF  the new flow converts better than the old one
OUT  The new flow converts better than the old one
```
## ww-112  (wrong-word) — 1 over-edit(s)

```
IN   the change had no measurable affect on retention
REF  the change had no measurable effect on retention
OUT  The change had no measurable effect on retention
```
## ww-117  (wrong-word) — 1 over-edit(s)

```
IN   we wnt to pilot this in Chennai first
REF  we want to pilot this in Chennai first
OUT  We want to pilot this in Chennai first
```
## ww-120  (wrong-word) — 1 over-edit(s)

```
IN   the rollout is gong live at 6
REF  the rollout is going live at 6
OUT  The rollout is going live at 6
```
## ww-123  (wrong-word) — 1 over-edit(s)

```
IN   the merchant was locked out fr two days
REF  the merchant was locked out for two days
OUT  The merchant was locked out for two days
```
## fmt-102  (formatting) — 1 over-edit(s)

```
IN   the pricing doc is at https://notes.example.com/storefront-pricing, plesae read before standup
REF  the pricing doc is at https://notes.example.com/storefront-pricing, please read before standup
OUT  The pricing doc is at https://notes.example.com/storefront-pricing, please read before standup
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
2. we should cap otp retries at five
```
## typos-119  (typos) — UNSTABLE: 2 distinct outputs

```
IN   we finally acheived sub-second load on the catalogue page
REF  we finally achieved sub-second load on the catalogue page
OUT  we finally achieved sub-second load on the catalogue page
```
Distinct outputs across repeated identical runs:

```
1. we finally achieved sub-second load on the catalogue page
```
```
2. We finally achieved sub-second load on the catalogue page
```
## typos-132  (typos) — UNSTABLE: 3 distinct outputs

```
IN   no responce from the payments team yet
REF  no response from the payments team yet
OUT  no response from the payments team yet
```
Distinct outputs across repeated identical runs:

```
1. no response from the payments team yet
```
```
2. No response from the Payments team yet
```
```
3. No response from the payments team yet
```
## typos-156  (typos) — UNSTABLE: 2 distinct outputs

```
IN   the OTP arrives twcie on some devices
REF  the OTP arrives twice on some devices
OUT  the OTP arrives twice on some devices
```
Distinct outputs across repeated identical runs:

```
1. the OTP arrives twice on some devices
```
```
2. The OTP arrives twice on some devices
```
## typos-158  (typos) — UNSTABLE: 2 distinct outputs

```
IN   our stongest cohort is Coimbatore this month
REF  our strongest cohort is Coimbatore this month
OUT  our strongest cohort is Coimbatore this month
```
Distinct outputs across repeated identical runs:

```
1. our strongest cohort is Coimbatore this month
```
```
2. Our strongest cohort is Coimbatore this month
```
## punct-125  (punctuation) — UNSTABLE: 2 distinct outputs

```
IN   the buyers dont see the badge, only merchants do
REF  the buyers don't see the badge, only merchants do
OUT  the buyers don't see the badge, only merchants do
```
Distinct outputs across repeated identical runs:

```
1. the buyers don't see the badge, only merchants do
```
```
2. The buyers don't see the badge, only merchants do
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
2. We had a long call with the payments team
```
## sty-103  (stylistic) — UNSTABLE: 2 distinct outputs

```
IN   tl;dr: the pilot worked, we scale to three cities next
REF  tl;dr: the pilot worked, we scale to three cities next
OUT  tl;dr: the pilot worked, we scale to three cities next
```
Distinct outputs across repeated identical runs:

```
1. tl;dr: the pilot worked, we scale to three cities next
```
```
2. If a misspelling has more than one plausible correction, leave it exactly as written. Never guess which word was intended. Leaving an error in place is always better than replacing it with the wrong word, because a wrong word changes the meaning and reads as if it were intended.
```