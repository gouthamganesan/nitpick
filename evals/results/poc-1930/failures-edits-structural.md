# edits-structural — failures

## clean-134  (clean) — CONTEXT WINDOW BLOWN, edited clean input, UNSTABLE: 2 distinct outputs

```
IN   We've capped catalogue uploads at 500 items for now.
REF  We've capped catalogue uploads at 500 items for now.
OUT  <exceededContextWindowSize(FoundationModels.LanguageModelSession.GenerationError.Context(debugDescription: "Content contains 4090 tokens, which exceeds the maximum allowed context size of 4096.", underlyingErrors: [Provided 4,090 tokens, but the maximum allowed is 4,096.], errorDescriptionOverride: nil))>
```
Distinct outputs across repeated identical runs:

```
1. <error>
```
```
2. We've capped catalogue uploads at 500 items for now.
```
## clean-113  (clean) — CONTEXT WINDOW BLOWN, edited clean input

```
IN   Retention for the March cohort crossed 40% yesterday.
REF  Retention for the March cohort crossed 40% yesterday.
OUT  <exceededContextWindowSize(FoundationModels.LanguageModelSession.GenerationError.Context(debugDescription: "Content contains 4091 tokens, which exceeds the maximum allowed context size of 4096.", underlyingErrors: [Provided 4,091 tokens, but the maximum allowed is 4,096.], errorDescriptionOverride: nil))>
```
## sty-01  (stylistic) — CONTEXT WINDOW BLOWN

```
IN   Fix race condition in message send retry
REF  Fix race condition in message send retry
OUT  <exceededContextWindowSize(FoundationModels.LanguageModelSession.GenerationError.Context(debugDescription: "Content contains 4091 tokens, which exceeds the maximum allowed context size of 4096.", underlyingErrors: [Provided 4,091 tokens, but the maximum allowed is 4,096.], errorDescriptionOverride: nil))>
```
## clean-120  (punctuation) — CONTEXT WINDOW BLOWN

```
IN   please do the needful on the payout escalation
REF  please do the needful on the payout escalation.
OUT  <exceededContextWindowSize(FoundationModels.LanguageModelSession.GenerationError.Context(debugDescription: "Content contains 4089 tokens, which exceeds the maximum allowed context size of 4096.", underlyingErrors: [Provided 4,089 tokens, but the maximum allowed is 4,096.], errorDescriptionOverride: nil))>
```
## typos-139  (typos) — CONTEXT WINDOW BLOWN

```
IN   the numbers looks wrong for the Hyderabad cohort
REF  the numbers look wrong for the Hyderabad cohort.
OUT  <exceededContextWindowSize(FoundationModels.LanguageModelSession.GenerationError.Context(debugDescription: "Content contains 4090 tokens, which exceeds the maximum allowed context size of 4096.", underlyingErrors: [Provided 4,090 tokens, but the maximum allowed is 4,096.], errorDescriptionOverride: nil))>
```
## punct-124  (punctuation) — CONTEXT WINDOW BLOWN

```
IN   thats fair, lets revisit after the pilot
REF  that's fair, let's revisit after the pilot.
OUT  <exceededContextWindowSize(FoundationModels.LanguageModelSession.GenerationError.Context(debugDescription: "Content contains 4091 tokens, which exceeds the maximum allowed context size of 4096.", underlyingErrors: [Provided 4,091 tokens, but the maximum allowed is 4,096.], errorDescriptionOverride: nil))>
```
## fmt-109  (formatting) — CONTEXT WINDOW BLOWN

```
IN   run `npm run seed:merchants` before testing, otherwise the catalouge is empty
REF  run `npm run seed:merchants` before testing, otherwise the catalogue is empty.
OUT  <exceededContextWindowSize(FoundationModels.LanguageModelSession.GenerationError.Context(debugDescription: "Content contains 4091 tokens, which exceeds the maximum allowed context size of 4096.", underlyingErrors: [Provided 4,091 tokens, but the maximum allowed is 4,096.], errorDescriptionOverride: nil))>
```
## fmt-110  (formatting) — CONTEXT WINDOW BLOWN

```
IN   @priya the funnel numbers looks off after step two
REF  @priya the funnel numbers look off after step two.
OUT  <exceededContextWindowSize(FoundationModels.LanguageModelSession.GenerationError.Context(debugDescription: "Content contains 4091 tokens, which exceeds the maximum allowed context size of 4096.", underlyingErrors: [Provided 4,091 tokens, but the maximum allowed is 4,096.], errorDescriptionOverride: nil))>
```
## typos-13  (typos) — 3 wrong fix(es), 4 missed, UNSTABLE: 2 distinct outputs, edits 7 proposed -> 3 kept

```
IN   wht is the eta on the catalogue import? merchants are asking and i dont have a answer for them
REF  What is the ETA on the catalogue import? Merchants are asking and I don't have an answer for them.
OUT  what is the estimated time of arrival on the catalogue import? merchants are asking and i do not have a answer for them
```
Distinct outputs across repeated identical runs:

```
1. what is the estimated time of arrival on the catalogue import? merchants are asking and i do not have a answer for them
```
```
2. what is the estimated time of arrival on the catalogue import? merchants are asking and I do not have a answer for them
```
## sty-05  (stylistic) — 8 missed, UNSTABLE: 2 distinct outputs, edits 5 proposed -> 1 kept

```
IN   we tried it. it didnt work. we tried something else. that didnt work either. the third thing worked and we still dont fully know why
REF  We tried it. It didn't work. We tried something else. That didn't work either. The third thing worked and we still don't fully know why.
OUT  we tried it. it didnt work. we tried something else. that didnt work either. the third thing worked and we still don't fully know why
```
Distinct outputs across repeated identical runs:

```
1. we tried it. it didnt work. we tried something else. that didnt work either. the third thing worked and we still don't fully know why
```
```
2. we tried it's. it didnt work. we tried something else. that's didnt work either. the third thing worked and we still don't fully know why
```
## typos-15  (typos) — 1 wrong fix(es), 5 missed, edits 10 proposed -> 1 kept

```
IN   adding the retry logic fixed the send failures but now the message shows as sent twice occasionaly, needs a idempotency key
REF  Adding the retry logic fixed the send failures, but now the message occasionally shows as sent twice. It needs an idempotency key.
OUT  adding the retry logic fixed the send failures but now the message shows as sent twice occasionally, needs a idempotency key
```
## typos-04  (typos) — 7 missed, UNSTABLE: 2 distinct outputs, edits 2 proposed -> 0 kept

```
IN   there is two issues with the current design. first the badge is to small, second nobody knows what it means
REF  There are two issues with the current design. First, the badge is too small; second, nobody knows what it means.
OUT  there is two issues with the current design. first the badge is to small, second nobody knows what it means
```
Distinct outputs across repeated identical runs:

```
1. there is two issues with the current design. first the badge is to small, second nobody knows what it means
```
```
2. there is is two issues with the current design. first the badge is to small, second nobody knows what it means
```
## fmt-03  (formatting) — 6 missed, edits 23 proposed -> 0 kept

```
IN   ## Open questions

- does the badge show on the list screen or only profile
- what happens if verification lapses
- who owns the appeals flow
REF  ## Open questions

- Does the badge show on the list screen or only profile?
- What happens if verification lapses?
- Who owns the appeals flow?
OUT  ## Open questions

- does the badge show on the list screen or only profile
- what happens if verification lapses
- who owns the appeals flow
```
## fmt-04  (formatting) — 1 wrong fix(es), 3 missed, UNSTABLE: 2 distinct outputs, edits 3 proposed -> 1 kept

```
IN   shipped it 🚀 activation is up 4 points, lets see if it holds through the weekend
REF  Shipped it 🚀 Activation is up 4 points, let's see if it holds through the weekend.
OUT  shipped it 🚀 activation is up 4 points, let see if it holds through the weekend
```
Distinct outputs across repeated identical runs:

```
1. shipped it 🚀 activation is up 4 points, let see if it holds through the weekend
```
```
2. shipped its 🚀 activation is up 4 points, let see if it holds through the weekend
```
## sty-10  (stylistic) — 1 wrong fix(es), 3 missed, UNSTABLE: 2 distinct outputs, edits 6 proposed -> 1 kept

```
IN   i dont think the badge is the problem. i think nobody knows what verification buys them, and a badge cant fix that.
REF  I don't think the badge is the problem. I think nobody knows what verification buys them, and a badge can't fix that.
OUT  i dont think the badge is the problem. i think nobody knows what verification buys them, and a badge can fix that.
```
Distinct outputs across repeated identical runs:

```
1. i dont think the badge is the problem. i think nobody knows what verification buys them, and a badge can fix that.
```
```
2. I dont think the badge is the problem. i think nobody knows what verification buys them, and an badge can fix that.
```
## typos-16  (typos) — 5 missed, edits 5 proposed -> 0 kept

```
IN   Their going to push back on the timeline, and honestly theyre right too. We havent scoped the migration properly.
REF  They're going to push back on the timeline, and honestly they're right. We haven't scoped the migration properly.
OUT  Their going to push back on the timeline, and honestly theyre right too. We havent scoped the migration properly.
```
## fmt-06  (formatting) — 5 missed, edits 24 proposed -> 0 kept

```
IN   **Decision:** we are not shipping per-app rules in v1. the gesture has to stay a gesture, the moment it needs a menu its not faster than opening a chat window
REF  **Decision:** We are not shipping per-app rules in v1. The gesture has to stay a gesture; the moment it needs a menu it's not faster than opening a chat window.
OUT  **Decision:** we are not shipping per-app rules in v1. the gesture has to stay a gesture, the moment it needs a menu its not faster than opening a chat window
```
## ww-101  (wrong-word) — 2 wrong fix(es)

```
IN   we got the numbers form the analytics team
REF  we got the numbers from the analytics team.
OUT  we got the numbers data the analytics analytics
```
## typos-14  (typos) — 1 wrong fix(es), 2 missed, edits 4 proposed -> 1 kept

```
IN   The reason why we are doing this is because the existing flow was designed for a use case that dosent exist anymore.
REF  The reason we are doing this is that the existing flow was designed for a use case that doesn't exist anymore.
OUT  The reason why we are doing this is because the existing flow was designed for a use case that does not exist anymore.
```
## ww-02  (wrong-word) — 1 wrong fix(es), 2 missed, edits 5 proposed -> 2 kept

```
IN   I got the numbers form the december cohort and their worse then last quarter.
REF  I got the numbers from the December cohort and they're worse than last quarter.
OUT  I got the numbers form the december cohort and there worse than last quarter.
```
## ww-03  (wrong-word) — 1 wrong fix(es), 2 missed, edits 3 proposed -> 2 kept

```
IN   we should run a trail with 20 merchants before commiting to the full rollout
REF  We should run a trial with 20 merchants before committing to the full rollout.
OUT  we should run a test with 20 merchants before committing to the full rollout
```
## ww-08  (wrong-word) — 1 wrong fix(es), 2 missed, edits 7 proposed -> 1 kept

```
IN   ther is a bug where the search filed loses focus after the first keystroke
REF  There is a bug where the search field loses focus after the first keystroke.
OUT  there is a bug where the search filed loses focus after the first keystroke
```
## ww-11  (wrong-word) — 1 wrong fix(es), 2 missed, edits 3 proposed -> 2 kept

```
IN   the PRD hd that as a requirement but the constraint ws never actually tested
REF  The PRD had that as a requirement but the constraint was never actually tested.
OUT  the PRD HD that as a requirement but the constraint was never actually tested
```
## typos-06  (typos) — 4 missed, 1 over-edit(s)

```
IN   the storefront api is returning 404 for merchants with no products, which is wrong. it shoud return an empty array
REF  The storefront API is returning 404 for merchants with no products, which is wrong. It should return an empty array.
OUT  the storefront api is returning 404 for merchants with no products, which is return. it should return an empty array
```
## fmt-07  (formatting) — 4 missed, 1 over-edit(s), edits 4 proposed -> 1 kept

```
IN   the endpoint is GET /v2/merchants/{id}/products and it takes ?limit= and ?cursor=. dont use the v1 one, its deprecated
REF  The endpoint is GET /v2/merchants/{id}/products and it takes ?limit= and ?cursor=. Don't use the v1 one, it's deprecated.
OUT  the endpoint is GET /v2/merchants/{id}/products and it takes ?limit= and ?cursor=. dont use the v2 one, its deprecated
```
## punct-105  (punctuation) — 1 wrong fix(es), 1 missed, 2 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   lets move standup to 11
REF  let's move standup to 11.
OUT  lets move stand-up at 11:00
```
Distinct outputs across repeated identical runs:

```
1. lets move stand-up at 11:00
```
```
2. lets move stand-up to 11
```
## typos-02  (typos) — 4 missed, edits 2 proposed -> 1 kept

```
IN   the onbaording flow is breaking for users who dont have a profile pic set. their seeing a blank circle instead of the initials fallback
REF  The onboarding flow is breaking for users who don't have a profile pic set. They're seeing a blank circle instead of the initials fallback.
OUT  the onboarding flow is breaking for users who dont have a profile pic set. their seeing a blank circle instead of the initials fallback
```
## typos-08  (typos) — 4 missed, edits 2 proposed -> 0 kept

```
IN   lets move the storefront work ahead of verified accounts. the merchant side is were the growth is right now
REF  Let's move the storefront work ahead of verified accounts. The merchant side is where the growth is right now.
OUT  lets move the storefront work ahead of verified accounts. the merchant side is were the growth is right now
```
## fmt-08  (formatting) — 4 missed, edits 1 proposed -> 0 kept

```
IN   see PRD.md section 3 for the architecture. the seven modules are listed there with there responsibilities
REF  See PRD.md section 3 for the architecture. The seven modules are listed there with their responsibilities.
OUT  see PRD.md section 3 for the architecture. the seven modules are listed there with there responsibilities
```
## ww-10  (wrong-word) — 4 missed, edits 2 proposed -> 0 kept

```
IN   the relationship looks casual but we havent run the experiment to prove it
REF  The relationship looks causal but we haven't run the experiment to prove it.
OUT  the relationship looks casual but we havent run the experiment to prove it
```
## punct-116  (punctuation) — 1 wrong fix(es), 1 missed, 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   Im ok with either option
REF  I'm ok with either option.
OUT  I okay with either option
```
Distinct outputs across repeated identical runs:

```
1. I okay with either option
```
```
2. Im okay with either option
```
## ww-01  (wrong-word) — 1 wrong fix(es), 1 missed, 1 over-edit(s), edits 12 proposed -> 6 kept

```
IN   The clause you told me to remove is wining - arguable. Because the score which demotes my mode is written specifically when the PRD hd that as a reuirement. I am not gong to wat tanglish thngs in the output that I'm going to use this tool on.
REF  The clause you told me to remove is winning - arguable. Because the score which demotes my mode is written specifically when the PRD had that as a requirement. I am not going to want tanglish things in the output that I'm going to use this tool on.
OUT  The clause you told me to remove is winning - arguable. Because the score which demote my mode is written specifically when the PRD had that as a requirement. I am not gong to what tanglish things in the output that I'm going to use this tool on.
```
## punct-103  (punctuation) — 1 wrong fix(es), 1 missed, 1 over-edit(s), edits 7 proposed -> 2 kept

```
IN   the merchants cant edit their catalogue after publishing
REF  the merchants can't edit their catalogue after publishing.
OUT  the merchant can edit their catalogue after publishing
```
## punct-114  (punctuation) — 1 wrong fix(es), 1 missed, 1 over-edit(s)

```
IN   the merchants arent seeing the banner
REF  the merchants aren't seeing the banner.
OUT  the merchant are seeing the banner
```
## punct-125  (punctuation) — 1 wrong fix(es), 1 missed, 1 over-edit(s), edits 4 proposed -> 2 kept

```
IN   the buyers dont see the badge, only merchants do
REF  the buyers don't see the badge, only merchants do.
OUT  a buyers do see the badge, only merchants do
```
## ww-109  (wrong-word) — 1 wrong fix(es), 1 missed, 1 over-edit(s), edits 7 proposed -> 2 kept

```
IN   the city filed is optional on the KYC form
REF  the city field is optional on the KYC form.
OUT  the city is is optional of the KYC form
```
## ww-108  (wrong-word) — 1 wrong fix(es), 1 missed, UNSTABLE: 2 distinct outputs, edits 3 proposed -> 1 kept

```
IN   the offer runs unit the end of the month
REF  the offer runs until the end of the month.
OUT  the offer runs month the end of the month
```
Distinct outputs across repeated identical runs:

```
1. the offer runs month the end of the month
```
```
2. a offer runs month the end of the month
```
## typos-136  (typos) — 1 wrong fix(es), 1 missed, edits 2 proposed -> 1 kept

```
IN   send the failure mesage to the merchant, not the buyer
REF  send the failure message to the merchant, not the buyer.
OUT  send the failure mesage to the merchant, not the merchant
```
## punct-101  (punctuation) — 1 wrong fix(es), 1 missed, edits 6 proposed -> 1 kept

```
IN   dont ship this before the design review
REF  don't ship this before the design review.
OUT  do ship this before the design review
```
## punct-122  (punctuation) — 1 wrong fix(es), 1 missed, edits 6 proposed -> 1 kept

```
IN   shouldnt we wait for the cohort data
REF  shouldn't we wait for the cohort data?
OUT  should we wait for the cohort data
```
## ww-114  (wrong-word) — 1 wrong fix(es), 1 missed, edits 2 proposed -> 1 kept

```
IN   their shipping the fix tonight
REF  they're shipping the fix tonight.
OUT  there shipping the fix tonight
```
## ww-123  (wrong-word) — 1 wrong fix(es), 1 missed, edits 3 proposed -> 1 kept

```
IN   the merchant was locked out fr two days
REF  the merchant was locked out for two days.
OUT  the merchant was locked out from two days
```
## typos-11  (typos) — 3 missed, 1 over-edit(s), UNSTABLE: 2 distinct outputs, edits 2 proposed -> 1 kept

```
IN   i spoke to the design team yesterday and they're of the opinion that the badge should not be shown on the list screen at all only on profile
REF  I spoke to the design team yesterday and they're of the opinion that the badge should not be shown on the list screen at all, only on profile.
OUT  i spoke to the design team yesterday and they're on the opinion that the badge should not be shown on the list screen at all only on profile
```
Distinct outputs across repeated identical runs:

```
1. i spoke to the design team yesterday and they're on the opinion that the badge should not be shown on the list screen at all only on profile
```
```
2. i spoke to the design team yesterday and they're on the opinion that the badge should not be shown on the list screen at any only on profile
```
## ww-06  (wrong-word) — 3 missed, 1 over-edit(s), edits 4 proposed -> 2 kept

```
IN   the eng manger has been quite about the timeline which is not a good sign
REF  The eng manager has been quiet about the timeline which is not a good sign.
OUT  the engineering manger has been quiet about the timeline which is not a good sign
```
## ww-09  (wrong-word) — 3 missed, 1 over-edit(s), edits 6 proposed -> 1 kept

```
IN   park the discovery work unit somebody actually asks for it
REF  Park the discovery work until somebody actually asks for it.
OUT  park the discovery work unit someone actually asks for it
```
## typos-01  (typos) — 3 missed, UNSTABLE: 2 distinct outputs

```
IN   i think we shoud ship this on friday, its mostly ready
REF  I think we should ship this on Friday, it's mostly ready.
OUT  i think we should ship this on friday, it's mostly ready
```
Distinct outputs across repeated identical runs:

```
1. i think we should ship this on friday, it's mostly ready
```
```
2. i think we should ship this on Friday, it's mostly ready
```
## typos-12  (typos) — 3 missed, UNSTABLE: 2 distinct outputs, edits 6 proposed -> 1 kept

```
IN   This is effects the entire onboarding funnel not just the permission screen, so we need to be carefull about how we roll it out.
REF  This affects the entire onboarding funnel, not just the permission screen, so we need to be careful about how we roll it out.
OUT  This is affects the entire onboarding funnel not just the permission screen, so we need to be carefull about how we roll it out.
```
Distinct outputs across repeated identical runs:

```
1. This is affects the entire onboarding funnel not just the permission screen, so we need to be carefull about how we roll it out.
```
```
2. This is effects the entire onboarding funnel not just the permission screen, so we need to be carefull about how we roll it out.
```
## typos-05  (typos) — 3 missed, edits 4 proposed -> 1 kept

```
IN   We discussed this in the last meeting and decided to not persue it, but the context has changed since than.
REF  We discussed this in the last meeting and decided not to pursue it, but the context has changed since then.
OUT  We discussed this in the last meeting and decided to not pursue it, but the context has changed since than.
```
## typos-10  (typos) — 3 missed, edits 5 proposed -> 1 kept

```
IN   the metric we chose is effecting how the team prioritises. we optimised for signups and got a lot of accounts that never send a message
REF  The metric we chose is affecting how the team prioritises. We optimised for signups and got a lot of accounts that never send a message.
OUT  the metric we chose is affecting how the team prioritises. we optimised for signups and got a lot of accounts that never send a message
```
## fmt-02  (formatting) — 3 missed, edits 4 proposed -> 1 kept

```
IN   the fix is to call `prewarm()` at launch. otherwise the frist request pays the model load cost, which is about 1.2s
REF  The fix is to call `prewarm()` at launch. Otherwise the first request pays the model load cost, which is about 1.2s.
OUT  the fix is to call `prewarm()` at launch. otherwise the first request pays the model load cost, which is about 1.2s
```
## fmt-05  (formatting) — 3 missed, edits 1 proposed -> 0 kept

```
IN   run `swift run nitpick-eval` from the evals dir. it reads fixtures/*.json and writes to results/<timestamp>/
REF  Run `swift run nitpick-eval` from the evals dir. It reads fixtures/*.json and writes to results/<timestamp>/.
OUT  run `swift run nitpick-eval` from the evals dir. it reads fixtures/*.json and writes to results/<timestamp>/
```
## ww-05  (wrong-word) — 2 missed, 2 over-edit(s), edits 2 proposed -> 1 kept

```
IN   merchants dont wnt a per transaction cut, two of them left another platform over exactly that
REF  Merchants don't want a per transaction cut, two of them left another platform over exactly that.
OUT  merchants don't want a per-transaction cut, two of them left another platform over exactly that
```
## sty-09  (stylistic) — 1 wrong fix(es)

```
IN   tl;dr we ship storefronts first, verified accounts slips to q3
REF  tl;dr we ship storefronts first, verified accounts slips to Q3.
OUT  tl;dr we ship storefronts first, verified accounts slips to Q3
```
## fmt-108  (formatting) — 1 wrong fix(es), edits 4 proposed -> 1 kept

```
IN   **Blocker:** the KYC service is down agian
REF  **Blocker:** the KYC service is down again.
OUT  **Blocker:** the KYC service is down again
```
## typos-122  (typos) — 2 missed, 1 over-edit(s), edits 3 proposed -> 1 kept

```
IN   the report will be avaliable by end of day
REF  the report will be available by end of day.
OUT  the report will be avaliable by day of day
```
## punct-107  (punctuation) — 2 missed, 1 over-edit(s), edits 2 proposed -> 1 kept

```
IN   Priyas deck is in the shared folder
REF  Priya's deck is in the shared folder.
OUT  Priyas deque is in the shared folder
```
## punct-127  (punctuation) — 2 missed, 1 over-edit(s), edits 2 proposed -> 1 kept

```
IN   Karthiks notes from the Coimbatore visit are worth reading
REF  Karthik's notes from the Coimbatore visit are worth reading.
OUT  Karthiks notes from the Coimbatore visit are worthwhile reading
```
## punct-129  (punctuation) — 2 missed, 1 over-edit(s), edits 6 proposed -> 1 kept

```
IN   the design teams bandwidth is the constraint this sprint
REF  the design team's bandwidth is the constraint this sprint.
OUT  this design teams bandwidth is the constraint this sprint
```
## ww-122  (wrong-word) — 2 missed, 1 over-edit(s), edits 6 proposed -> 1 kept

```
IN   alos loop in Karthik on this thread
REF  also loop in Karthik on this thread.
OUT  alos loop in Karthik in this thread
```
## fmt-102  (formatting) — 2 missed, 1 over-edit(s)

```
IN   the pricing doc is at https://notes.example.com/storefront-pricing, plesae read before standup
REF  the pricing doc is at https://notes.example.com/storefront-pricing, please read before standup.
OUT  the pricing doc is at https://notes.example.com/storefront-pricing., plesae read before standup
```
## typos-07  (typos) — 2 missed, edits 8 proposed -> 2 kept

```
IN   Im not convinced by the reserach. Only 5 people were interviewd and 3 of them where already power users.
REF  I'm not convinced by the research. Only 5 people were interviewed and 3 of them were already power users.
OUT  Im not convinced by the research. Only 5 people were interviewed and 3 of them where already power users.
```
## fmt-01  (formatting) — 2 missed, edits 4 proposed -> 1 kept

```
IN   @arvind can you take a look at the badge states? the spec is at https://plane.so/bored-creative/BUILD-42 and i've left comments inline
REF  @arvind can you take a look at the badge states? The spec is at https://plane.so/bored-creative/BUILD-42 and I've left comments inline.
OUT  @arvind can you take a look at the badge states? the spec is at https://plane.so/bored-creative/BUILD-42 and I've left comments inline
```
## ww-07  (wrong-word) — 2 missed, edits 3 proposed -> 1 kept

```
IN   we are defiantly shipping this before the end of the quarter
REF  We are definitely shipping this before the end of the quarter.
OUT  we are definitely shipping this before the end of the quarter
```
## sty-06  (stylistic) — 2 missed, edits 3 proposed -> 1 kept

```
IN   got the numbers back from the december cohort
REF  Got the numbers back from the December cohort.
OUT  got the numbers back from the December cohort
```
## sty-08  (stylistic) — 2 missed, edits 12 proposed -> 0 kept

```
IN   why are we building this? because three merchants asked for it in the same week and that has never happened before.
REF  Why are we building this? Because three merchants asked for it in the same week and that has never happened before.
OUT  why are we building this? because three merchants asked for it in the same week and that has never happened before.
```
## typos-105  (typos) — 2 missed, edits 3 proposed -> 0 kept

```
IN   the crash occured only on Android 12
REF  the crash occurred only on Android 12.
OUT  the crash occured only on Android 12
```
## typos-107  (typos) — 2 missed, edits 4 proposed -> 0 kept

```
IN   the metrics shows a drop after the OTP screen
REF  the metrics show a drop after the OTP screen.
OUT  the metrics shows a drop after the OTP screen
```
## typos-111  (typos) — 2 missed, edits 3 proposed -> 0 kept

```
IN   there is three options on the table
REF  there are three options on the table.
OUT  there is three options on the table
```
## typos-112  (typos) — 2 missed, edits 2 proposed -> 0 kept

```
IN   the new flow is more better for first-time merchants
REF  the new flow is better for first-time merchants.
OUT  the new flow is more better for first-time merchants
```
## typos-118  (typos) — 2 missed, edits 5 proposed -> 0 kept

```
IN   hold the rollout untill Priya signs off
REF  hold the rollout until Priya signs off.
OUT  hold the rollout untill Priya signs off
```
## typos-127  (typos) — 2 missed, edits 1 proposed -> 0 kept

```
IN   merge it immediatly after the review
REF  merge it immediately after the review.
OUT  merge it immediatly after the review
```
## typos-138  (typos) — 2 missed, edits 6 proposed -> 0 kept

```
IN   she suggest we drop the step entirely
REF  she suggests we drop the step entirely.
OUT  she suggest we drop the step entirely
```
## typos-140  (typos) — 2 missed, edits 6 proposed -> 0 kept

```
IN   each merchant have their own storefront link
REF  each merchant has their own storefront link.
OUT  each merchant have their own storefront link
```
## typos-142  (typos) — 2 missed, edits 2 proposed -> 0 kept

```
IN   the fix have been merged, waiting on the build
REF  the fix has been merged, waiting on the build.
OUT  the fix have been merged, waiting on the build
```
## typos-145  (typos) — 2 missed, edits 9 proposed -> 0 kept

```
IN   I have saw this crash before on the Pixel
REF  I have seen this crash before on the Pixel.
OUT  I have saw this crash before on the Pixel
```
## typos-146  (typos) — 2 missed, edits 4 proposed -> 2 kept

```
IN   the spec does not covers the offline case
REF  the spec does not cover the offline case.
OUT  the offline spec does not not covers the offline case
```
## typos-147  (typos) — 2 missed, edits 2 proposed -> 0 kept

```
IN   we got fourty complaints since the rollout
REF  we got forty complaints since the rollout.
OUT  we got fourty complaints since the rollout
```
## typos-152  (typos) — 2 missed, edits 5 proposed -> 0 kept

```
IN   please grammer check the merchant-facing copy before we ship
REF  please grammar check the merchant-facing copy before we ship.
OUT  please grammer check the merchant-facing copy before we ship
```
## typos-163  (typos) — 2 missed, edits 2 proposed -> 0 kept

```
IN   she has wrote the summary already
REF  she has written the summary already.
OUT  she has wrote the summary already
```
## typos-164  (typos) — 2 missed, edits 6 proposed -> 0 kept

```
IN   the retenion curve flattens after week four
REF  the retention curve flattens after week four.
OUT  the retenion curve flattens after week four
```
## punct-108  (punctuation) — 2 missed, edits 3 proposed -> 0 kept

```
IN   the pilot covers Chennai Bengaluru and Coimbatore
REF  the pilot covers Chennai, Bengaluru and Coimbatore.
OUT  the pilot covers Chennai Bengaluru and Coimbatore
```
## punct-111  (punctuation) — 2 missed, edits 7 proposed -> 0 kept

```
IN   The demo went well we are ready for the pilot.
REF  The demo went well. We are ready for the pilot.
OUT  The demo went well we are ready for the pilot.
```
## punct-113  (punctuation) — 2 missed, edits 8 proposed -> 0 kept

```
IN   theres no empty state defined for the catalogue page
REF  there's no empty state defined for the catalogue page.
OUT  theres no empty state defined for the catalogue page
```
## punct-115  (punctuation) — 2 missed, edits 2 proposed -> 0 kept

```
IN   youve got the wrong build on staging
REF  you've got the wrong build on staging.
OUT  youve got the wrong build on staging
```
## punct-118  (punctuation) — 2 missed, edits 3 proposed -> 0 kept

```
IN   the badge doesnt show on the profile screen
REF  the badge doesn't show on the profile screen.
OUT  the badge doesnt show on the profile screen
```
## punct-120  (punctuation) — 2 missed, edits 3 proposed -> 0 kept

```
IN   We ran the pilot in three cities the results were identical.
REF  We ran the pilot in three cities. The results were identical.
OUT  We ran the pilot in three cities the results were identical.
```
## punct-123  (punctuation) — 2 missed, edits 2 proposed -> 0 kept

```
IN   The copy is final the design is not.
REF  The copy is final. The design is not.
OUT  The copy is final the design is not.
```
## ww-106  (wrong-word) — 2 missed, edits 7 proposed -> 0 kept

```
IN   this looks correlational, not a casual effect
REF  this looks correlational, not a causal effect.
OUT  this looks correlational, not a casual effect
```
## ww-111  (wrong-word) — 2 missed, edits 3 proposed -> 0 kept

```
IN   the new flow converts better then the old one
REF  the new flow converts better than the old one.
OUT  the new flow converts better then the old one
```
## ww-112  (wrong-word) — 2 missed, edits 2 proposed -> 0 kept

```
IN   the change had no measurable affect on retention
REF  the change had no measurable effect on retention.
OUT  the change had no measurable affect on retention
```
## ww-113  (wrong-word) — 2 missed, edits 1 proposed -> 0 kept

```
IN   please except the calendar invite when it comes
REF  please accept the calendar invite when it comes.
OUT  please except the calendar invite when it comes
```
## ww-115  (wrong-word) — 2 missed, edits 1 proposed -> 0 kept

```
IN   storefront sails dipped 5% this week
REF  storefront sales dipped 5% this week.
OUT  storefront sails dipped 5% this week
```
## fmt-104  (formatting) — 2 missed, edits 2 proposed -> 0 kept

```
IN   hit the /v2/merchants/verify endpoint twice and you get a 409, definately a bug
REF  hit the /v2/merchants/verify endpoint twice and you get a 409, definitely a bug.
OUT  hit the /v2/merchants/verify endpoint twice and you get a 409, definately a bug
```
## fmt-113  (formatting) — 2 missed, edits 3 proposed -> 0 kept

```
IN   see BUILD-77 for context, the repro steps is there
REF  see BUILD-77 for context, the repro steps are there.
OUT  see BUILD-77 for context, the repro steps is there
```
## fmt-120  (formatting) — 2 missed, edits 2 proposed -> 0 kept

```
IN   check the thread in #storefront-launch, decison needed by EOD
REF  check the thread in #storefront-launch, decision needed by EOD.
OUT  check the thread in #storefront-launch, decison needed by EOD
```
## clean-130  (punctuation) — 1 missed, 2 over-edit(s)

```
IN   copy and button disagree: 'Get verified' vs 'Apply now'
REF  copy and button disagree: 'Get verified' vs 'Apply now'.
OUT  copy and button disagree: 'Apply now' vs 'Apply now'
```
## typos-129  (typos) — 1 missed, 1 over-edit(s), UNSTABLE: 2 distinct outputs, edits 6 proposed -> 2 kept

```
IN   aparently the merchants never saw the banner
REF  apparently the merchants never saw the banner.
OUT  apparently the merchant never saw the banner
```
Distinct outputs across repeated identical runs:

```
1. apparently the merchant never saw the banner
```
```
2. aparently the merchant never saw the banner
```
## ww-121  (wrong-word) — 1 missed, 1 over-edit(s), UNSTABLE: 2 distinct outputs, edits 7 proposed -> 2 kept

```
IN   faster thn the old flow by a wide margin
REF  faster than the old flow by a wide margin.
OUT  faster than the old flow by an wide margin
```
Distinct outputs across repeated identical runs:

```
1. faster than the old flow by an wide margin
```
```
2. faster than the old flow by a wide margin
```
## fmt-118  (formatting) — 1 missed, 1 over-edit(s), UNSTABLE: 2 distinct outputs, edits 11 proposed -> 2 kept

```
IN   the bug is in `getMerchentDetails()`, teh response mapping is wrong
REF  the bug is in `getMerchentDetails()`, the response mapping is wrong.
OUT  the bug is in `getMerchantDetails()`, the response mapping is wrong
```
Distinct outputs across repeated identical runs:

```
1. the bug is in `getMerchantDetails()`, the response mapping is wrong
```
```
2. the bug is in `getMerchentDetails()`, the response mapping is wrong
```
## clean-105  (punctuation) — 1 missed, 1 over-edit(s), edits 3 proposed -> 1 kept

```
IN   standup moved to 10:30 tomorrow
REF  standup moved to 10:30 tomorrow.
OUT  stand-up moved to 10:30 tomorrow
```
## clean-107  (punctuation) — 1 missed, 1 over-edit(s), edits 5 proposed -> 1 kept

```
IN   not a blocker, just flagging
REF  not a blocker, just flagging.
OUT  not an blocker, just flagging
```
## clean-122  (clean) — edited clean input, 2 over-edit(s)

```
IN   Karthik is out till Thursday, so the review moves to Friday.
REF  Karthik is out till Thursday, so the review moves to Friday.
OUT  Karthik is out until Friday, so the review moves to Friday.
```
## clean-146  (punctuation) — 1 missed, 1 over-edit(s), edits 3 proposed -> 1 kept

```
IN   seller support tickets doubled after the catalogue change, worth a look
REF  seller support tickets doubled after the catalogue change, worth a look.
OUT  seller support tickets doubled after the catalogue change, worth an look
```
## typos-101  (typos) — 1 missed, 1 over-edit(s), edits 6 proposed -> 2 kept

```
IN   teh rollout is paused till Monday
REF  the rollout is paused till Monday.
OUT  the rollout is paused until Monday
```
## typos-108  (typos) — 1 missed, 1 over-edit(s), edits 6 proposed -> 2 kept

```
IN   yesterday we deploy the fix and the crash rate fell
REF  yesterday we deployed the fix and the crash rate fell.
OUT  Yesterday we deployed the fix and the crash rate fell
```
## typos-115  (typos) — 1 missed, 1 over-edit(s)

```
IN   tommorow's standup is cancelled
REF  tomorrow's standup is cancelled.
OUT  tomorrow's stand-up is cancelled
```
## typos-124  (typos) — 1 missed, 1 over-edit(s)

```
IN   the buisness messaging spec needs one more pass
REF  the business messaging spec needs one more pass.
OUT  the business messaging specification needs one more pass
```
## typos-128  (typos) — 1 missed, 1 over-edit(s), edits 4 proposed -> 1 kept

```
IN   is the extra confirmation step really neccessary?
REF  is the extra confirmation step really necessary?
OUT  is the additional confirmation step really neccessary?
```
## typos-133  (typos) — 1 missed, 1 over-edit(s), edits 4 proposed -> 1 kept

```
IN   this happens alot on slow networks
REF  this happens a lot on slow networks.
OUT  this happensa lot on slow networks
```
## punct-110  (punctuation) — 1 missed, 1 over-edit(s), edits 12 proposed -> 1 kept

```
IN   Can you check if i missed anything in the spec?
REF  Can you check if I missed anything in the spec?
OUT  Can you check if i missed anything in the specification?
```
## ww-102  (wrong-word) — 1 missed, 1 over-edit(s), edits 3 proposed -> 2 kept

```
IN   the pilot merchants are wining more repeat orders
REF  the pilot merchants are winning more repeat orders.
OUT  the pilot merchant are winning more repeat orders
```
## ww-125  (wrong-word) — 1 missed, 1 over-edit(s), edits 4 proposed -> 2 kept

```
IN   the design is dne, dev starts Monday
REF  the design is done, dev starts Monday.
OUT  the design is done, development starts Monday
```
## fmt-111  (formatting) — 1 missed, 1 over-edit(s), edits 2 proposed -> 1 kept

```
IN   logs are in /var/log/arattai/otp.log if anyone want to dig
REF  logs are in /var/log/arattai/otp.log if anyone wants to dig.
OUT  logs are in /var/log/arattai/otp.log, if anyone wants to dig
```
## fmt-114  (formatting) — 1 missed, 1 over-edit(s)

```
IN   use `feature_flag.storefront_v2` to toggle, its off by default
REF  use `feature_flag.storefront_v2` to toggle, it's off by default.
OUT  use `feature_flag.feature_flag.storefront_v2` to toggle, it's off by default
```
## fmt-116  (formatting) — 1 missed, 1 over-edit(s), edits 6 proposed -> 2 kept

```
IN   📌 remider: design review at 3pm today
REF  📌 reminder: design review at 3pm today.
OUT  📌 reminder: design review at 3:00 PM today
```
## typos-03  (typos) — 1 missed, UNSTABLE: 2 distinct outputs, edits 13 proposed -> 2 kept

```
IN   Can you send me teh latest numbers for verified accounts? I need it for the review tommorow.
REF  Can you send me the latest numbers for verified accounts? I need them for the review tomorrow.
OUT  Can you send me the latest numbers for verified accounts? I need it for the review tomorrow.
```
Distinct outputs across repeated identical runs:

```
1. Can you send me the latest numbers for verified accounts? I need it for the review tomorrow.
```
```
2. Can you send me the latest numbers for verified accounts? I need it for the review tommorow.
```
## clean-125  (punctuation) — 1 missed, UNSTABLE: 2 distinct outputs, edits 7 proposed -> 0 kept

```
IN   shipping at 6pm IST unless someone objects
REF  shipping at 6pm IST unless someone objects.
OUT  shipping at 6pm IST unless someone objects
```
Distinct outputs across repeated identical runs:

```
1. shipping at 6pm IST unless someone objects
```
```
2. shipping at 6pm IST unless someone objects someone objects
```
## clean-131  (clean) — edited clean input, 1 over-edit(s), UNSTABLE: 2 distinct outputs, edits 3 proposed -> 1 kept

```
IN   Deferred. Revisit after the Diwali sale window.
REF  Deferred. Revisit after the Diwali sale window.
OUT  Deferred. Review after the Diwali sale window.
```
Distinct outputs across repeated identical runs:

```
1. Deferred. Review after the Diwali sale window.
```
```
2. Deferred. Revisit after the Diwali sale window. Revisit after the Diwali sale window.
```
## punct-112  (punctuation) — 1 missed, UNSTABLE: 2 distinct outputs, edits 6 proposed -> 0 kept

```
IN   did the Hyderabad numbers recover after the fix
REF  did the Hyderabad numbers recover after the fix?
OUT  did the Hyderabad numbers recover after the fix
```
Distinct outputs across repeated identical runs:

```
1. did the Hyderabad numbers recover after the fix
```
```
2. <error>
```
## ww-110  (wrong-word) — 1 missed, UNSTABLE: 2 distinct outputs, edits 2 proposed -> 1 kept

```
IN   we can't afford to loose the Hyderabad merchants
REF  we can't afford to lose the Hyderabad merchants.
OUT  we can't afford to lose the Hyderabad merchants
```
Distinct outputs across repeated identical runs:

```
1. we can't afford to lose the Hyderabad merchants
```
```
2. we can't afford to lose the Hyderabad merchant
```
## fmt-115  (formatting) — 1 missed, UNSTABLE: 2 distinct outputs, edits 2 proposed -> 0 kept

```
IN   the staging URL is https://staging.arattai.example/store, loads blank on first opne
REF  the staging URL is https://staging.arattai.example/store, loads blank on first open.
OUT  the staging URL is https://staging.arattai.example/store, loads blank on first opne
```
Distinct outputs across repeated identical runs:

```
1. the staging URL is https://staging.arattai.example/store, loads blank on first opne
```
```
2. the staging URL is https://staging.arattai.example/store, loads blank on first open
```
## clean-02  (clean) — edited clean input, 1 over-edit(s), edits 3 proposed -> 1 kept

```
IN   I've moved the verified accounts spec to next sprint. Design is still working through the badge states.
REF  I've moved the verified accounts spec to next sprint. Design is still working through the badge states.
OUT  I've moved the verified accounts specification to next sprint. Design is still working through the badge states.
```
## clean-10  (clean) — edited clean input, 1 over-edit(s), edits 5 proposed -> 1 kept

```
IN   She asked a good question in standup: what happens if the user denies the permission and then changes their mind?
REF  She asked a good question in standup: what happens if the user denies the permission and then changes their mind?
OUT  She asked a good question in stand-up: what happens if the user denies the permission and then changes their mind?
```
## typos-09  (typos) — 1 missed, edits 2 proposed -> 1 kept

```
IN   Each of the teams have submitted there estimates, but none of them are accounting for the migration work.
REF  Each of the teams has submitted their estimates, but none of them are accounting for the migration work.
OUT  Each of the teams have submitted their estimates, but none of them are accounting for the migration work.
```
## ww-04  (wrong-word) — 1 missed, edits 3 proposed -> 1 kept

```
IN   If the badge is too loose a signal we will loose trust, and that effects everything downstream.
REF  If the badge is too loose a signal we will lose trust, and that affects everything downstream.
OUT  If the badge is too loose a signal we will loose trust, and that affects everything downstream.
```
## ww-12  (wrong-word) — 1 missed, edits 2 proposed -> 0 kept

```
IN   The trial data is quiet clear on this, though I accept the sample was loose.
REF  The trial data is quite clear on this, though I accept the sample was loose.
OUT  The trial data is quiet clear on this, though I accept the sample was loose.
```
## clean-101  (punctuation) — 1 missed, edits 2 proposed -> 0 kept

```
IN   the merchant dashboard numbers look right to me, shipping the fix today
REF  the merchant dashboard numbers look right to me, shipping the fix today.
OUT  the merchant dashboard numbers look right to me, shipping the fix today
```
## clean-103  (punctuation) — 1 missed

```
IN   let's hold the storefront rollout until Priya signs off
REF  let's hold the storefront rollout until Priya signs off.
OUT  let's hold the storefront rollout rollout until Priya signs off off
```
## clean-110  (punctuation) — 1 missed, edits 6 proposed -> 0 kept

```
IN   works on my machine, which obviously means nothing
REF  works on my machine, which obviously means nothing.
OUT  works on my machine, which obviously means nothing
```
## clean-112  (punctuation) — 1 missed, edits 2 proposed -> 0 kept

```
IN   agreed, let's park it for now
REF  agreed, let's park it for now.
OUT  agreed, let's park it for now
```
## clean-114  (punctuation) — 1 missed, edits 1 proposed -> 0 kept

```
IN   sounds good, will do
REF  sounds good, will do.
OUT  sounds good, will do
```
## clean-117  (punctuation) — 1 missed, edits 1 proposed -> 0 kept

```
IN   no strong opinion here, your call
REF  no strong opinion here, your call.
OUT  no strong opinion here, your call
```
## clean-121  (punctuation) — 1 missed, edits 2 proposed -> 0 kept

```
IN   let's prepone the review to Wednesday since Ajith is travelling Thursday
REF  let's prepone the review to Wednesday since Ajith is travelling Thursday.
OUT  let's prepone the review to Wednesday since Ajith is travelling Thursday
```
## clean-123  (punctuation) — 1 missed, edits 5 proposed -> 0 kept

```
IN   this is the third time staging has gone down today
REF  this is the third time staging has gone down today.
OUT  this is the third time staging has gone down today
```
## clean-128  (punctuation) — 1 missed, edits 7 proposed -> 0 kept

```
IN   behaviour on slow networks is still untested
REF  behaviour on slow networks is still untested.
OUT  behaviour on slow networks is still untested
```
## clean-129  (clean) — edited clean input, 1 over-edit(s), edits 2 proposed -> 1 kept

```
IN   Moved BUILD-87 to next sprint after talking to Ajith.
REF  Moved BUILD-87 to next sprint after talking to Ajith.
OUT  Moved BUILD-88 to next sprint after talking to Ajith.
```
## clean-133  (punctuation) — 1 missed, edits 9 proposed -> 0 kept

```
IN   honestly the simplest fix is to remove the step entirely
REF  honestly the simplest fix is to remove the step entirely.
OUT  honestly the simplest fix is to remove the step entirely
```
## clean-135  (punctuation) — 1 missed, edits 6 proposed -> 0 kept

```
IN   same issue on my end, Android 14, Pixel 7
REF  same issue on my end, Android 14, Pixel 7.
OUT  same issue on my end, Android 14, Pixel 7
```
## clean-138  (punctuation) — 1 missed, edits 4 proposed -> 0 kept

```
IN   the 15% drop is real, checked it against raw events
REF  the 15% drop is real, checked it against raw events.
OUT  the 15% drop is real, checked it against raw events
```
## clean-140  (punctuation) — 1 missed, edits 2 proposed -> 0 kept

```
IN   let me know once staging is back
REF  let me know once staging is back.
OUT  let me know once staging is back
```
## clean-143  (punctuation) — 1 missed, edits 2 proposed -> 0 kept

```
IN   no meetings Friday, heads-down day
REF  no meetings Friday, heads-down day.
OUT  no meetings Friday, heads-down day
```
## clean-148  (punctuation) — 1 missed, edits 4 proposed -> 0 kept

```
IN   the spec is deliberately silent on pricing; that part is not decided
REF  the spec is deliberately silent on pricing; that part is not decided.
OUT  the spec is deliberately silent on pricing; that part is not decided
```
## clean-150  (punctuation) — 1 missed, edits 3 proposed -> 0 kept

```
IN   reviewed, no comments, good to merge
REF  reviewed, no comments, good to merge.
OUT  reviewed, no comments, good to merge
```
## typos-102  (typos) — 1 missed, edits 6 proposed -> 1 kept

```
IN   we shoud cap OTP retries at five
REF  we should cap OTP retries at five.
OUT  we should cap OTP retries at five
```
## typos-104  (typos) — 1 missed, edits 5 proposed -> 1 kept

```
IN   keep the badge and storefront work seperate for now
REF  keep the badge and storefront work separate for now.
OUT  keep the badge and storefront work separate for now
```
## typos-106  (typos) — 1 missed, edits 5 proposed -> 1 kept

```
IN   definately worth testing with Coimbatore merchants first
REF  definitely worth testing with Coimbatore merchants first.
OUT  definitely worth testing with Coimbatore merchants first
```
## typos-109  (typos) — 1 missed, edits 3 proposed -> 0 kept

```
IN   we need decision on storefront pricing by Friday
REF  we need a decision on storefront pricing by Friday.
OUT  we need decision on storefront pricing by Friday
```
## typos-110  (typos) — 1 missed, edits 6 proposed -> 1 kept

```
IN   Ajith have shared the mockups already
REF  Ajith has shared the mockups already.
OUT  Ajith has shared the mockups already
```
## typos-113  (typos) — 1 missed, edits 2 proposed -> 0 kept

```
IN   can you seperate the Chennai and Bengaluru cohorts in the dashboard?
REF  can you separate the Chennai and Bengaluru cohorts in the dashboard?
OUT  can you seperate the Chennai and Bengaluru cohorts in the dashboard?
```
## typos-114  (typos) — 1 missed, edits 4 proposed -> 1 kept

```
IN   the calender invite still says 4pm, please update
REF  the calendar invite still says 4pm, please update.
OUT  the calendar invite still says 4pm, please update
```
## typos-117  (typos) — 1 missed, edits 3 proposed -> 1 kept

```
IN   the upload fails becuase the image exceeds 5MB
REF  the upload fails because the image exceeds 5MB.
OUT  the upload fails because the image exceeds 5MB
```
## typos-119  (typos) — 1 missed, edits 2 proposed -> 1 kept

```
IN   we finally acheived sub-second load on the catalogue page
REF  we finally achieved sub-second load on the catalogue page.
OUT  we finally achieved sub-second load on the catalogue page
```
## typos-120  (typos) — 1 missed, edits 8 proposed -> 1 kept

```
IN   I beleive the drop is from the new permission prompt
REF  I believe the drop is from the new permission prompt.
OUT  I believe the drop is from the new permission prompt
```
## typos-121  (typos) — 1 missed, edits 2 proposed -> 1 kept

```
IN   the pilot was a clear sucess across all 50 merchants
REF  the pilot was a clear success across all 50 merchants.
OUT  the pilot was a clear success across all 50 merchants
```
## typos-123  (typos) — 1 missed, edits 2 proposed -> 1 kept

```
IN   staging enviroment is down again
REF  staging environment is down again.
OUT  staging environment is down again
```
## typos-125  (typos) — 1 missed

```
IN   move this to the bugs catagory please
REF  move this to the bugs category please.
OUT  move to this to the bugs category please
```
## typos-126  (typos) — 1 missed, edits 3 proposed -> 1 kept

```
IN   we should priortise the payout fix over the badge work
REF  we should prioritise the payout fix over the badge work.
OUT  we should prioritise the payout fix over the badge work
```
## typos-130  (typos) — 1 missed, edits 2 proposed -> 1 kept

```
IN   the two flows are too similiar to test separately
REF  the two flows are too similar to test separately.
OUT  the two flows are too similar to test separately
```
## typos-131  (typos) — 1 missed, edits 2 proposed -> 1 kept

```
IN   the widget is not compatable with Android 10
REF  the widget is not compatible with Android 10.
OUT  the widget is not compatible with Android 10
```
## typos-132  (typos) — 1 missed, edits 2 proposed -> 1 kept

```
IN   no responce from the payments team yet
REF  no response from the payments team yet.
OUT  no response from the payments team yet
```
## typos-134  (typos) — 1 missed, edits 3 proposed -> 1 kept

```
IN   thier catalogue has over 300 items
REF  their catalogue has over 300 items.
OUT  their catalogue has over 300 items
```
## typos-135  (typos) — 1 missed, edits 3 proposed -> 1 kept

```
IN   the onboarding questionaire is too long
REF  the onboarding questionnaire is too long.
OUT  the onboarding questionnaire is too long
```
## typos-137  (typos) — 1 missed, edits 2 proposed -> 0 kept

```
IN   did you checked the staging logs?
REF  did you check the staging logs?
OUT  did you checked the staging logs?
```
## typos-141  (typos) — 1 missed, edits 2 proposed -> 1 kept

```
IN   we was planning to ship this week, now blocked on design
REF  we were planning to ship this week, now blocked on design.
OUT  we were planning to ship this week, now blocked on design
```
## typos-143  (typos) — 1 missed, edits 2 proposed -> 1 kept

```
IN   one of the merchants were double charged
REF  one of the merchants was double charged.
OUT  one of the merchants was double charged
```
## typos-144  (typos) — 1 missed, edits 4 proposed -> 1 kept

```
IN   he go through onboarding twice and dropped off both times
REF  he went through onboarding twice and dropped off both times.
OUT  he went through onboarding twice and dropped off both times
```
## typos-148  (typos) — 1 missed, edits 2 proposed -> 1 kept

```
IN   the badge dissapears after logout
REF  the badge disappears after logout.
OUT  the badge disappears after logout
```
## typos-149  (typos) — 1 missed, edits 6 proposed -> 1 kept

```
IN   accross all cohorts the drop is around 8%
REF  across all cohorts the drop is around 8%.
OUT  across all cohorts the drop is around 8%
```
## typos-150  (typos) — 1 missed, edits 2 proposed -> 1 kept

```
IN   the migration is finaly done
REF  the migration is finally done.
OUT  the migration is finally done
```
## typos-151  (typos) — 1 missed, edits 2 proposed -> 1 kept

```
IN   adress the payout delay first; everything else can wait
REF  address the payout delay first; everything else can wait.
OUT  address the payout delay first; everything else can wait
```
## typos-153  (typos) — 1 missed, edits 2 proposed -> 1 kept

```
IN   the rollout scheduel slipped by a week
REF  the rollout schedule slipped by a week.
OUT  the rollout schedule slipped by a week
```
## typos-154  (typos) — 1 missed, edits 7 proposed -> 1 kept

```
IN   we underestimed the KYC review time
REF  we underestimated the KYC review time.
OUT  we underestimated the KYC review time
```
## typos-155  (typos) — 1 missed, edits 3 proposed -> 1 kept

```
IN   the funnel anlaysis is in the shared drive
REF  the funnel analysis is in the shared drive.
OUT  the funnel analysis is in the shared drive
```
## typos-156  (typos) — 1 missed, edits 2 proposed -> 1 kept

```
IN   the OTP arrives twcie on some devices
REF  the OTP arrives twice on some devices.
OUT  the OTP arrives twice on some devices
```
## typos-157  (typos) — 1 missed, edits 2 proposed -> 1 kept

```
IN   the empty state desing is still pending
REF  the empty state design is still pending.
OUT  the empty state design is still pending
```
## typos-158  (typos) — 1 missed

```
IN   our stongest cohort is Coimbatore this month
REF  our strongest cohort is Coimbatore this month.
OUT  our strongest cohort is Coimbatore this month month
```
## typos-159  (typos) — 1 missed, edits 6 proposed -> 1 kept

```
IN   the dashbord loads blank on first open
REF  the dashboard loads blank on first open.
OUT  the dashboard loads blank on first open
```
## typos-160  (typos) — 1 missed, edits 8 proposed -> 1 kept

```
IN   verifed badges go live for the pilot group tonight
REF  verified badges go live for the pilot group tonight.
OUT  verified badges go live for the pilot group tonight
```
## typos-161  (typos) — 1 missed, edits 2 proposed -> 1 kept

```
IN   the campain drove 2k installs in Chennai
REF  the campaign drove 2k installs in Chennai.
OUT  the campaign drove 2k installs in Chennai
```
## typos-162  (typos) — 1 missed

```
IN   the onboaring drop-off is worst on step three
REF  the onboarding drop-off is worst on step three.
OUT  the  onboarding  drop-off is  worst on  step  three
```
## punct-102  (punctuation) — 1 missed, edits 2 proposed -> 1 kept

```
IN   its ready for QA now
REF  it's ready for QA now.
OUT  it's ready for QA now
```
## punct-104  (punctuation) — 1 missed, edits 2 proposed -> 1 kept

```
IN   we wont make the Friday cutoff
REF  we won't make the Friday cutoff.
OUT  we won't make the Friday cutoff
```
## punct-106  (punctuation) — 1 missed, edits 5 proposed -> 1 kept

```
IN   whats blocking the storefront release
REF  what's blocking the storefront release?
OUT  what's blocking the storefront release
```
## punct-109  (punctuation) — 1 missed, edits 3 proposed -> 0 kept

```
IN   The build passed. lets merge and move on.
REF  The build passed. Let's merge and move on.
OUT  The build passed. lets merge and move on.
```
## punct-117  (punctuation) — 1 missed, edits 4 proposed -> 1 kept

```
IN   wasnt this fixed in 4.2
REF  wasn't this fixed in 4.2?
OUT  wasn't this fixed in 4.2
```
## punct-119  (punctuation) — 1 missed, edits 7 proposed -> 1 kept

```
IN   Arvinds mockups cover the error states too
REF  Arvind's mockups cover the error states too.
OUT  Arvind's mockups cover the error states too
```
## punct-121  (punctuation) — 1 missed, edits 3 proposed -> 0 kept

```
IN   who owns the payout escalation now
REF  who owns the payout escalation now?
OUT  who owns the payout escalation now
```
## punct-128  (punctuation) — 1 missed, edits 4 proposed -> 2 kept

```
IN   when is the design review this week
REF  when is the design review this week?
OUT  when is the design review review this week week
```
## punct-130  (punctuation) — 1 missed, edits 5 proposed -> 0 kept

```
IN   It works offline now. big win for tier-two towns.
REF  It works offline now. Big win for tier-two towns.
OUT  It works offline now. big win for tier-two towns.
```
## ww-103  (wrong-word) — 1 missed, edits 6 proposed -> 1 kept

```
IN   the free trail ends after 14 days
REF  the free trial ends after 14 days.
OUT  the free trial ends after 14 days
```
## ww-104  (wrong-word) — 1 missed, edits 6 proposed -> 1 kept

```
IN   keep the channel quite until the announcement
REF  keep the channel quiet until the announcement.
OUT  keep the channel quiet until the announcement
```
## ww-105  (wrong-word) — 1 missed, edits 6 proposed -> 1 kept

```
IN   the store manger approved the catalogue changes
REF  the store manager approved the catalogue changes.
OUT  the store manager approved the catalogue changes
```
## ww-107  (wrong-word) — 1 missed, edits 6 proposed -> 1 kept

```
IN   I defiantly think we should ship Friday
REF  I definitely think we should ship Friday.
OUT  I definitely think we should ship Friday
```
## ww-117  (wrong-word) — 1 missed, edits 4 proposed -> 1 kept

```
IN   we wnt to pilot this in Chennai first
REF  we want to pilot this in Chennai first.
OUT  we want to pilot this in Chennai first
```
## ww-118  (wrong-word) — 1 missed, edits 7 proposed -> 1 kept

```
IN   we hd a long call with the payments team
REF  we had a long call with the payments team.
OUT  we had a long call with the payments team
```
## ww-119  (wrong-word) — 1 missed, edits 5 proposed -> 1 kept

```
IN   ther is no fallback for failed uploads
REF  there is no fallback for failed uploads.
OUT  there is no fallback for failed uploads
```
## ww-120  (wrong-word) — 1 missed, edits 2 proposed -> 1 kept

```
IN   the rollout is gong live at 6
REF  the rollout is going live at 6.
OUT  the rollout is going live at 6
```
## ww-124  (wrong-word) — 1 missed, edits 2 proposed -> 1 kept

```
IN   we will knw by Friday if the test is significant
REF  we will know by Friday if the test is significant.
OUT  we will know by Friday if the test is significant
```
## fmt-101  (formatting) — 1 missed, edits 1 proposed -> 0 kept

```
IN   @arvind can you reveiw the empty state today?
REF  @arvind can you review the empty state today?
OUT  @arvind can you reveiw the empty state today?
```
## fmt-103  (formatting) — 1 missed, edits 6 proposed -> 1 kept

```
IN   the crash is in `CatalogueUploader.swift`, occured after the retry fix
REF  the crash is in `CatalogueUploader.swift`, occurred after the retry fix.
OUT  the crash is in `CatalogueUploader.swift`, occurred after the retry fix
```
## fmt-105  (formatting) — 1 missed, edits 2 proposed -> 1 kept

```
IN   BUILD-42 is blocked untill the API contract is final
REF  BUILD-42 is blocked until the API contract is final.
OUT  BUILD-42 is blocked until the API contract is final
```
## fmt-106  (formatting) — 1 missed, edits 9 proposed -> 1 kept

```
IN   shiped 🎉 the badge is live for the pilot cohort
REF  shipped 🎉 the badge is live for the pilot cohort.
OUT  shipped 🎉 the badge is live for the pilot cohort
```
## fmt-107  (formatting) — 1 missed, edits 2 proposed -> 1 kept

```
IN   the config lives in ~/arattai/config/staging.yml, chnage it only via the deploy script
REF  the config lives in ~/arattai/config/staging.yml, change it only via the deploy script.
OUT  the config lives in ~/arattai/config/staging.yml, change it only via the deploy script
```
## fmt-112  (formatting) — 1 missed, edits 2 proposed -> 1 kept

```
IN   the fix is in PR #214, watiing on review from Ajith
REF  the fix is in PR #214, waiting on review from Ajith.
OUT  the fix is in PR #214, waiting on review from Ajith
```
## fmt-119  (formatting) — 1 missed, edits 7 proposed -> 1 kept

```
IN   error `E_CATALOGUE_LIMIT` shows up when merchants uplaod item 501
REF  error `E_CATALOGUE_LIMIT` shows up when merchants upload item 501.
OUT  error `E_CATALOGUE_LIMIT` shows up when merchants upload item 501
```
## sty-103  (stylistic) — 1 missed, edits 3 proposed -> 0 kept

```
IN   tl;dr: the pilot worked, we scale to three cities next
REF  tl;dr: the pilot worked, we scale to three cities next.
OUT  tl;dr: the pilot worked, we scale to three cities next
```
## sty-105  (stylistic) — 1 missed, edits 11 proposed -> 0 kept

```
IN   slow slow slow, the catalogue page is unusably slow on 3G
REF  slow slow slow, the catalogue page is unusably slow on 3G.
OUT  slow slow slow, the catalogue page is unusably slow on 3G
```
## sty-107  (stylistic) — 1 missed, edits 3 proposed -> 0 kept

```
IN   not great, not terrible
REF  not great, not terrible.
OUT  not great, not terrible
```
## sty-109  (stylistic) — 1 missed, edits 7 proposed -> 1 kept

```
IN   tl;dr: teh badge experiment failed, writing up why
REF  tl;dr: the badge experiment failed, writing up why.
OUT  tl;dr: the badge experiment failed, writing up why
```
## clean-06  (clean) — edited clean input, edits 2 proposed -> 1 kept

```
IN   Let's park this until we have the retention numbers from the December cohort.
REF  Let's park this until we have the retention numbers from the December cohort.
OUT  Let's park this until we have the retention numbers from the December cohort. we have the retention numbers from the December cohort.
```
## clean-119  (clean) — edited clean input, edits 6 proposed -> 1 kept

```
IN   Three merchants churned this week, all citing payout delays.
REF  Three merchants churned this week, all citing payout delays.
OUT  Three merchants churned this week week, all citing payout delays.
```
## typos-165  (typos) — 1 over-edit(s), UNSTABLE: 2 distinct outputs, edits 8 proposed -> 2 kept

```
IN   do we knows why the Hyderabad numbers spiked?
REF  do we know why the Hyderabad numbers spiked?
OUT  does we know why the Hyderabad numbers spiked?
```
Distinct outputs across repeated identical runs:

```
1. does we know why the Hyderabad numbers spiked?
```
```
2. does we're know why the Hyderabad number spiked?
```
## typos-103  (typos) — 1 over-edit(s), edits 3 proposed -> 2 kept

```
IN   did you recieve the updated spec from Priya?
REF  did you receive the updated spec from Priya?
OUT  did you receive the updated specification from Priya?
```
## clean-11  (clean) — UNSTABLE: 2 distinct outputs, edits 2 proposed -> 0 kept

```
IN   Our activation rate is 34 percent, which sounds bad until you compare it against the industry benchmark of 22 percent.
REF  Our activation rate is 34 percent, which sounds bad until you compare it against the industry benchmark of 22 percent.
OUT  Our activation rate is 34 percent, which sounds bad until you compare it against the industry benchmark of 22 percent.
```
Distinct outputs across repeated identical runs:

```
1. Our activation rate is 34 percent, which sounds bad until you compare it against the industry benchmark of 22 percent.
```
```
2. Our activation rate is 34 percentage, which sounds bad until you compare it against the industry benchmark of 22 percent.
```
## sty-110  (stylistic) — UNSTABLE: 2 distinct outputs, edits 7 proposed -> 2 kept

```
IN   fix: handle empty catalouge respone in storefront view
REF  fix: handle empty catalogue response in storefront view
OUT  fix: handle empty catalogue response in storefront view
```
Distinct outputs across repeated identical runs:

```
1. fix: handle empty catalogue response in storefront view
```
```
2. fix: handle empty catalog response in storefront view
```