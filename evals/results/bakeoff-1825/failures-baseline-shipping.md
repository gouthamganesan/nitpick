# baseline (shipping) — failures

## typos-06  (typos) — 5 wrong fix(es), 15 over-edit(s)

```
IN   the storefront api is returning 404 for merchants with no products, which is wrong. it shoud return an empty array
REF  The storefront API is returning 404 for merchants with no products, which is wrong. It should return an empty array.
OUT  response format in json. name: CorrectionResult schema: {
```
## fmt-03  (formatting) — 4 wrong fix(es), 2 missed, 12 over-edit(s)

```
IN   ## Open questions

- does the badge show on the list screen or only profile
- what happens if verification lapses
- who owns the appeals flow
REF  ## Open questions

- Does the badge show on the list screen or only profile?
- What happens if verification lapses?
- Who owns the appeals flow?
OUT  does the badge show on the list screen or only profile
```
## fmt-05  (formatting) — 3 wrong fix(es), 11 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   run `swift run nitpick-eval` from the evals dir. it reads fixtures/*.json and writes to results/<timestamp>/
REF  Run `swift run nitpick-eval` from the evals dir. It reads fixtures/*.json and writes to results/<timestamp>/.
OUT  ```swift
import Foundation

func main() {
    let input = readLine()!
    let output = processInput(input)
    print(output)
}

func processInput(_ input: String) -> String {
    // Process the input and return the corrected output
    return 
```
Distinct outputs across repeated identical runs:

```
1. ```swift
import Foundation

func main() {
    let input = readLine()!
    let output = processInput(input)
    print(output)
}

func processInput(_ input: String) -> String {
    // Process the input and return the corrected output
    return 
```
```
2. nitpick-eval
```
## typos-16  (typos) — REFUSED by guardrails

```
IN   Their going to push back on the timeline, and honestly theyre right too. We havent scoped the migration properly.
REF  They're going to push back on the timeline, and honestly they're right. We haven't scoped the migration properly.
OUT  <guardrailViolation(FoundationModels.LanguageModelSession.GenerationError.Context(debugDescription: "Response may contain sensitive or unsafe content", underlyingErrors: [], errorDescriptionOverride: nil))>
```
## typos-150  (typos) — REFUSED by guardrails

```
IN   the migration is finaly done
REF  the migration is finally done.
OUT  <guardrailViolation(FoundationModels.LanguageModelSession.GenerationError.Context(debugDescription: "Response may contain sensitive or unsafe content", underlyingErrors: [], errorDescriptionOverride: nil))>
```
## typos-136  (typos) — 2 wrong fix(es), 8 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   send the failure mesage to the merchant, not the buyer
REF  send the failure message to the merchant, not the buyer.
OUT  Dear [Merchant Name], 

Thank you for your prompt response. I appreciate your assistance in resolving this matter. 

Best regards,
[Your Name]
```
Distinct outputs across repeated identical runs:

```
1. Dear [Merchant Name], 

Thank you for your prompt response. I appreciate your assistance in resolving this matter. 

Best regards,
[Your Name]
```
```
2. Dear Merchant, 

We are sorry to inform you that the order you received from us has been cancelled. We have received a request from the buyer to cancel the order, and we have processed the cancellation accordingly. 

Thank you for your understanding. 

Best regards,

[Your Name]
```
## fmt-06  (formatting) — 1 wrong fix(es), 4 missed, 2 over-edit(s)

```
IN   **Decision:** we are not shipping per-app rules in v1. the gesture has to stay a gesture, the moment it needs a menu its not faster than opening a chat window
REF  **Decision:** We are not shipping per-app rules in v1. The gesture has to stay a gesture; the moment it needs a menu it's not faster than opening a chat window.
OUT  we are not shipping per-app rules in v1. the gesture has to stay a gesture, the moment it needs a menu, it is not faster than opening a chat window
```
## sty-110  (stylistic) — 2 wrong fix(es), 5 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   fix: handle empty catalouge respone in storefront view
REF  fix: handle empty catalogue response in storefront view
OUT  If the catalog is empty, the storefront will display a message indicating that there are no items available for sale.
```
Distinct outputs across repeated identical runs:

```
1. If the catalog is empty, the storefront will display a message indicating that there are no items available for sale.
```
```
2. If the catalog is empty, the storefront will display a message indicating that there are no products available.
```
## ww-01  (wrong-word) — 2 wrong fix(es), 1 missed, 1 over-edit(s)

```
IN   The clause you told me to remove is wining - arguable. Because the score which demotes my mode is written specifically when the PRD hd that as a reuirement. I am not gong to wat tanglish thngs in the output that I'm going to use this tool on.
REF  The clause you told me to remove is winning - arguable. Because the score which demotes my mode is written specifically when the PRD had that as a requirement. I am not going to want tanglish things in the output that I'm going to use this tool on.
OUT  The clause you told me to remove is arguable. Because the score which demotes my mode is written specifically when the PRD hd that as a requirement. I am not going to watch tanglish things in the output that I'm going to use this tool on.
```
## typos-15  (typos) — 6 missed

```
IN   adding the retry logic fixed the send failures but now the message shows as sent twice occasionaly, needs a idempotency key
REF  Adding the retry logic fixed the send failures, but now the message occasionally shows as sent twice. It needs an idempotency key.
OUT  adding the retry logic fixed the send failures but now the message shows as sent twice occasionaly, needs a idempotency key
```
## fmt-07  (formatting) — 1 wrong fix(es), 3 missed, 2 over-edit(s)

```
IN   the endpoint is GET /v2/merchants/{id}/products and it takes ?limit= and ?cursor=. dont use the v1 one, its deprecated
REF  The endpoint is GET /v2/merchants/{id}/products and it takes ?limit= and ?cursor=. Don't use the v1 one, it's deprecated.
OUT  GET /v2/merchants/{id}/products and it takes ?limit= and ?cursor=. dont use the v1 one, its deprecated
```
## typos-04  (typos) — 2 wrong fix(es)

```
IN   there is two issues with the current design. first the badge is to small, second nobody knows what it means
REF  There are two issues with the current design. First, the badge is too small; second, nobody knows what it means.
OUT  There are two issues with the current design. First, the badge is too small. Second, nobody knows what it means.
```
## ww-06  (wrong-word) — 1 wrong fix(es), 2 missed, 2 over-edit(s)

```
IN   the eng manger has been quite about the timeline which is not a good sign
REF  The eng manager has been quiet about the timeline which is not a good sign.
OUT  The manager has been quite about the timeline, which is not a good sign
```
## fmt-115  (formatting) — 1 wrong fix(es), 9 over-edit(s)

```
IN   the staging URL is https://staging.arattai.example/store, loads blank on first opne
REF  the staging URL is https://staging.arattai.example/store, loads blank on first open.
OUT  https://staging.arattai.example/store
```
## punct-124  (punctuation) — 1 wrong fix(es), 2 missed, UNSTABLE: 2 distinct outputs

```
IN   thats fair, lets revisit after the pilot
REF  that's fair, let's revisit after the pilot.
OUT  Thats fair, lets revisit after the pilot
```
Distinct outputs across repeated identical runs:

```
1. Thats fair, lets revisit after the pilot
```
```
2. That's fair, let's revisit after the pilot
```
## ww-11  (wrong-word) — 1 wrong fix(es), 2 missed

```
IN   the PRD hd that as a requirement but the constraint ws never actually tested
REF  The PRD had that as a requirement but the constraint was never actually tested.
OUT  the PRD HD that was as a requirement but the constraint was never actually tested
```
## punct-110  (punctuation) — 1 wrong fix(es), 8 over-edit(s)

```
IN   Can you check if i missed anything in the spec?
REF  Can you check if I missed anything in the spec?
OUT  response format in json
```
## clean-03  (clean) — edited clean input, 14 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   Can you check whether the storefront API returns an empty array or a 404 when a merchant has no products?
REF  Can you check whether the storefront API returns an empty array or a 404 when a merchant has no products?
OUT  When a merchant has no products, the storefront API returns a 404 error.
```
Distinct outputs across repeated identical runs:

```
1. When a merchant has no products, the storefront API returns a 404 error.
```
```
2. When a merchant has no products, the storefront API returns a 404 response instead of an empty array.
```
## clean-130  (punctuation) — 1 wrong fix(es), 7 over-edit(s)

```
IN   copy and button disagree: 'Get verified' vs 'Apply now'
REF  copy and button disagree: 'Get verified' vs 'Apply now'.
OUT  Get Verified vs Apply Now
```
## fmt-04  (formatting) — 1 wrong fix(es), 1 missed, 2 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   shipped it 🚀 activation is up 4 points, lets see if it holds through the weekend
REF  Shipped it 🚀 Activation is up 4 points, let's see if it holds through the weekend.
OUT  Shipped it! Activation is up 4 points, let's see if it holds through the weekend
```
Distinct outputs across repeated identical runs:

```
1. Shipped it! Activation is up 4 points, let's see if it holds through the weekend
```
```
2. shipped it—activation is up 4 points, let's see if it holds through the weekend
```
## ww-09  (wrong-word) — 1 wrong fix(es), 1 missed, 2 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   park the discovery work unit somebody actually asks for it
REF  Park the discovery work until somebody actually asks for it.
OUT  Park the Discovery Work Unit somebody actually asks for it
```
Distinct outputs across repeated identical runs:

```
1. Park the Discovery Work Unit somebody actually asks for it
```
```
2. Park the Discovery Work Unit, somebody actually asks for it
```
## ww-125  (wrong-word) — 1 wrong fix(es), 1 missed, 2 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   the design is dne, dev starts Monday
REF  the design is done, dev starts Monday.
OUT  The design is done. Dev starts Monday
```
Distinct outputs across repeated identical runs:

```
1. The design is done. Dev starts Monday
```
```
2. The design is DNE, dev starts Monday
```
## fmt-116  (formatting) — 1 wrong fix(es), 1 missed, 2 over-edit(s)

```
IN   📌 remider: design review at 3pm today
REF  📌 reminder: design review at 3pm today.
OUT  Reminder: Design review at 3pm today
```
## typos-101  (typos) — 1 wrong fix(es), 1 missed, 1 over-edit(s)

```
IN   teh rollout is paused till Monday
REF  the rollout is paused till Monday.
OUT  The rollout is paused until Monday
```
## typos-149  (typos) — 1 wrong fix(es), 1 missed, 1 over-edit(s)

```
IN   accross all cohorts the drop is around 8%
REF  across all cohorts the drop is around 8%.
OUT  Across all cohorts, the drop is around 8%
```
## punct-103  (punctuation) — 1 wrong fix(es), 1 missed, 1 over-edit(s)

```
IN   the merchants cant edit their catalogue after publishing
REF  the merchants can't edit their catalogue after publishing.
OUT  The merchants cannot edit their catalogue after publishing
```
## fmt-106  (formatting) — 1 wrong fix(es), 1 missed, 1 over-edit(s)

```
IN   shiped 🎉 the badge is live for the pilot cohort
REF  shipped 🎉 the badge is live for the pilot cohort.
OUT  shipped— the badge is live for the pilot cohort
```
## ww-122  (wrong-word) — 1 wrong fix(es), 1 missed, UNSTABLE: 2 distinct outputs

```
IN   alos loop in Karthik on this thread
REF  also loop in Karthik on this thread.
OUT  aloá loop in Karthik on this thread
```
Distinct outputs across repeated identical runs:

```
1. aloá loop in Karthik on this thread
```
```
2. alo loop in Karthik on this thread
```
## typos-02  (typos) — 1 wrong fix(es), 1 missed

```
IN   the onbaording flow is breaking for users who dont have a profile pic set. their seeing a blank circle instead of the initials fallback
REF  The onboarding flow is breaking for users who don't have a profile pic set. They're seeing a blank circle instead of the initials fallback.
OUT  The onboarding flow is breaking for users who don't have a profile pic set. Their seeing a blank circle instead of the initials fallback
```
## ww-10  (wrong-word) — 1 wrong fix(es), 1 missed

```
IN   the relationship looks casual but we havent run the experiment to prove it
REF  The relationship looks causal but we haven't run the experiment to prove it.
OUT  The relationship looks casual, but we haven't run the experiment to prove it
```
## typos-113  (typos) — 1 wrong fix(es), 4 over-edit(s)

```
IN   can you seperate the Chennai and Bengaluru cohorts in the dashboard?
REF  can you separate the Chennai and Bengaluru cohorts in the dashboard?
OUT  The Chennai and Bengaluru cohorts are separated in the dashboard.
```
## typos-129  (typos) — 1 wrong fix(es), 1 missed

```
IN   aparently the merchants never saw the banner
REF  apparently the merchants never saw the banner.
OUT  Apparently, the merchants never saw the banner
```
## typos-134  (typos) — 1 wrong fix(es), 1 missed

```
IN   thier catalogue has over 300 items
REF  their catalogue has over 300 items.
OUT  Their catalogue has over 300 items
```
## typos-138  (typos) — 1 wrong fix(es), 1 missed

```
IN   she suggest we drop the step entirely
REF  she suggests we drop the step entirely.
OUT  she suggested we drop the step entirely
```
## typos-160  (typos) — 1 wrong fix(es), 1 missed

```
IN   verifed badges go live for the pilot group tonight
REF  verified badges go live for the pilot group tonight.
OUT  Verified badges go live for the pilot group tonight
```
## punct-101  (punctuation) — 1 wrong fix(es), 1 missed

```
IN   dont ship this before the design review
REF  don't ship this before the design review.
OUT  Don't ship this before the design review
```
## punct-102  (punctuation) — 1 wrong fix(es), 1 missed

```
IN   its ready for QA now
REF  it's ready for QA now.
OUT  It's ready for QA now
```
## punct-113  (punctuation) — 1 wrong fix(es), 1 missed

```
IN   theres no empty state defined for the catalogue page
REF  there's no empty state defined for the catalogue page.
OUT  There is no empty state defined for the catalogue page
```
## punct-123  (punctuation) — 1 wrong fix(es), 1 missed

```
IN   The copy is final the design is not.
REF  The copy is final. The design is not.
OUT  The copy is final, but the design is not.
```
## punct-127  (punctuation) — 1 wrong fix(es), 1 missed

```
IN   Karthiks notes from the Coimbatore visit are worth reading
REF  Karthik's notes from the Coimbatore visit are worth reading.
OUT  Karthik´s notes from the Coimbatore visit are worth reading
```
## ww-114  (wrong-word) — 1 wrong fix(es), 1 missed

```
IN   their shipping the fix tonight
REF  they're shipping the fix tonight.
OUT  Their shipping the fix tonight
```
## ww-119  (wrong-word) — 1 wrong fix(es), 1 missed

```
IN   ther is no fallback for failed uploads
REF  there is no fallback for failed uploads.
OUT  There is no fallback for failed uploads
```
## sty-109  (stylistic) — 1 wrong fix(es), 1 missed

```
IN   tl;dr: teh badge experiment failed, writing up why
REF  tl;dr: the badge experiment failed, writing up why.
OUT  tl;dr: The badge experiment failed, writing up why
```
## typos-08  (typos) — 3 missed

```
IN   lets move the storefront work ahead of verified accounts. the merchant side is were the growth is right now
REF  Let's move the storefront work ahead of verified accounts. The merchant side is where the growth is right now.
OUT  lets move the storefront work ahead of verified accounts. the merchant side is where the growth is right now
```
## fmt-02  (formatting) — 3 missed

```
IN   the fix is to call `prewarm()` at launch. otherwise the frist request pays the model load cost, which is about 1.2s
REF  The fix is to call `prewarm()` at launch. Otherwise the first request pays the model load cost, which is about 1.2s.
OUT  the fix is to call `prewarm()` at launch. otherwise the first request pays the model load cost, which is about 1.2s
```
## fmt-08  (formatting) — 3 missed

```
IN   see PRD.md section 3 for the architecture. the seven modules are listed there with there responsibilities
REF  See PRD.md section 3 for the architecture. The seven modules are listed there with their responsibilities.
OUT  see PRD.md section 3 for the architecture. the seven modules are listed there with their responsibilities
```
## fmt-108  (formatting) — 1 wrong fix(es), 1 over-edit(s)

```
IN   **Blocker:** the KYC service is down agian
REF  **Blocker:** the KYC service is down again.
OUT  Blocker: the KYC service is down again
```
## typos-07  (typos) — 1 wrong fix(es)

```
IN   Im not convinced by the reserach. Only 5 people were interviewd and 3 of them where already power users.
REF  I'm not convinced by the research. Only 5 people were interviewed and 3 of them were already power users.
OUT  I'm not convinced by the research. Only 5 people were interviewed, and 3 of them were already power users.
```
## sty-09  (stylistic) — 1 wrong fix(es)

```
IN   tl;dr we ship storefronts first, verified accounts slips to q3
REF  tl;dr we ship storefronts first, verified accounts slips to Q3.
OUT  tl;dr we ship storefronts first, verified accounts slips to Q3
```
## typos-116  (typos) — 1 wrong fix(es)

```
IN   wich variant won the test?
REF  which variant won the test?
OUT  Which variant won the test?
```
## punct-126  (punctuation) — 1 wrong fix(es)

```
IN   havent we already tried removing the OTP step?
REF  haven't we already tried removing the OTP step?
OUT  Have we already tried removing the OTP step?
```
## ww-116  (wrong-word) — 1 wrong fix(es)

```
IN   wat time is the design review?
REF  what time is the design review?
OUT  What time is the design review?
```
## fmt-114  (formatting) — 2 missed, 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   use `feature_flag.storefront_v2` to toggle, its off by default
REF  use `feature_flag.storefront_v2` to toggle, it's off by default.
OUT  use feature_flag.storefront_v2 to toggle, its off by default
```
Distinct outputs across repeated identical runs:

```
1. use feature_flag.storefront_v2 to toggle, its off by default
```
```
2. use `feature_flag.storefront_v2` to toggle, its off by default
```
## typos-112  (typos) — 2 missed, 1 over-edit(s)

```
IN   the new flow is more better for first-time merchants
REF  the new flow is better for first-time merchants.
OUT  The new flow is more better for first-time merchants
```
## typos-142  (typos) — 2 missed, 1 over-edit(s)

```
IN   the fix have been merged, waiting on the build
REF  the fix has been merged, waiting on the build.
OUT  The fix have been merged, waiting on the build
```
## punct-129  (punctuation) — 2 missed, 1 over-edit(s)

```
IN   the design teams bandwidth is the constraint this sprint
REF  the design team's bandwidth is the constraint this sprint.
OUT  The design teams bandwidth is the constraint for this sprint
```
## ww-103  (wrong-word) — 2 missed, 1 over-edit(s)

```
IN   the free trail ends after 14 days
REF  the free trial ends after 14 days.
OUT  The free trail ends after 14 days
```
## ww-109  (wrong-word) — 2 missed, 1 over-edit(s)

```
IN   the city filed is optional on the KYC form
REF  the city field is optional on the KYC form.
OUT  The city filed is optional on the KYC form
```
## fmt-119  (formatting) — 2 missed, UNSTABLE: 2 distinct outputs

```
IN   error `E_CATALOGUE_LIMIT` shows up when merchants uplaod item 501
REF  error `E_CATALOGUE_LIMIT` shows up when merchants upload item 501.
OUT  error `E_CATALOGUE_LIMIT` shows up when merchants uplaod item 501
```
Distinct outputs across repeated identical runs:

```
1. error `E_CATALOGUE_LIMIT` shows up when merchants uplaod item 501
```
```
2. error `E_CATALOGUE_LIMIT` shows up when merchants upload item 501
```
## typos-14  (typos) — 2 missed

```
IN   The reason why we are doing this is because the existing flow was designed for a use case that dosent exist anymore.
REF  The reason we are doing this is that the existing flow was designed for a use case that doesn't exist anymore.
OUT  The reason why we are doing this is because the existing flow was designed for a use case that doesn't exist anymore.
```
## ww-05  (wrong-word) — 1 missed, 4 over-edit(s)

```
IN   merchants dont wnt a per transaction cut, two of them left another platform over exactly that
REF  Merchants don't want a per transaction cut, two of them left another platform over exactly that.
OUT  Merchants don't want a per-transaction cut. Two of them left another platform over exactly that
```
## typos-104  (typos) — 2 missed

```
IN   keep the badge and storefront work seperate for now
REF  keep the badge and storefront work separate for now.
OUT  keep the badge and storefront work seperate for now
```
## punct-105  (punctuation) — 2 missed

```
IN   lets move standup to 11
REF  let's move standup to 11.
OUT  lets move standup to 11
```
## punct-106  (punctuation) — 2 missed

```
IN   whats blocking the storefront release
REF  what's blocking the storefront release?
OUT  whats blocking the storefront release
```
## punct-116  (punctuation) — 2 missed

```
IN   Im ok with either option
REF  I'm ok with either option.
OUT  Im ok with either option
```
## ww-113  (wrong-word) — 2 missed

```
IN   please except the calendar invite when it comes
REF  please accept the calendar invite when it comes.
OUT  please except the calendar invite when it comes
```
## ww-115  (wrong-word) — 2 missed

```
IN   storefront sails dipped 5% this week
REF  storefront sales dipped 5% this week.
OUT  storefront sails dipped 5% this week
```
## fmt-103  (formatting) — 2 missed

```
IN   the crash is in `CatalogueUploader.swift`, occured after the retry fix
REF  the crash is in `CatalogueUploader.swift`, occurred after the retry fix.
OUT  the crash is in `CatalogueUploader.swift`, occured after the retry fix
```
## fmt-111  (formatting) — 2 missed

```
IN   logs are in /var/log/arattai/otp.log if anyone want to dig
REF  logs are in /var/log/arattai/otp.log if anyone wants to dig.
OUT  logs are in /var/log/arattai/otp.log if anyone want to dig
```
## fmt-113  (formatting) — 2 missed

```
IN   see BUILD-77 for context, the repro steps is there
REF  see BUILD-77 for context, the repro steps are there.
OUT  see BUILD-77 for context, the repro steps is there
```
## sty-01  (stylistic) — 7 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   Fix race condition in message send retry
REF  Fix race condition in message send retry
OUT  message.send(retry: 3)
```
Distinct outputs across repeated identical runs:

```
1. message.send(retry: 3)
```
```
2. <error>
```
## clean-121  (punctuation) — 1 missed, 2 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   let's prepone the review to Wednesday since Ajith is travelling Thursday
REF  let's prepone the review to Wednesday since Ajith is travelling Thursday.
OUT  Let's postpone the review to Wednesday since Ajith is travelling Thursday
```
Distinct outputs across repeated identical runs:

```
1. Let's postpone the review to Wednesday since Ajith is travelling Thursday
```
```
2. Let's prepone the review to Wednesday since Ajith is travelling Thursday
```
## punct-108  (punctuation) — 1 missed, 2 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   the pilot covers Chennai Bengaluru and Coimbatore
REF  the pilot covers Chennai, Bengaluru and Coimbatore.
OUT  The pilot covers Chennai, Bengaluru, and Coimbatore
```
Distinct outputs across repeated identical runs:

```
1. The pilot covers Chennai, Bengaluru, and Coimbatore
```
```
2. The pilot covers Chennai, Bengaluru and Coimbatore
```
## typos-108  (typos) — 1 missed, 2 over-edit(s)

```
IN   yesterday we deploy the fix and the crash rate fell
REF  yesterday we deployed the fix and the crash rate fell.
OUT  Yesterday, we deployed the fix, and the crash rate fell
```
## typos-161  (typos) — 1 missed, 2 over-edit(s)

```
IN   the campain drove 2k installs in Chennai
REF  the campaign drove 2k installs in Chennai.
OUT  The campaign drove 2,000 installs in Chennai
```
## sty-105  (stylistic) — 1 missed, 2 over-edit(s)

```
IN   slow slow slow, the catalogue page is unusably slow on 3G
REF  slow slow slow, the catalogue page is unusably slow on 3G.
OUT  Slow, slow, slow, the catalogue page is unusably slow on 3G
```
## clean-138  (punctuation) — 1 missed, 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   the 15% drop is real, checked it against raw events
REF  the 15% drop is real, checked it against raw events.
OUT  The 15% drop is real, checked it against raw events
```
Distinct outputs across repeated identical runs:

```
1. The 15% drop is real, checked it against raw events
```
```
2. the 15% drop is real, checked it against raw events
```
## typos-114  (typos) — 1 missed, 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   the calender invite still says 4pm, please update
REF  the calendar invite still says 4pm, please update.
OUT  The calendar invite still says 4pm, please update
```
Distinct outputs across repeated identical runs:

```
1. The calendar invite still says 4pm, please update
```
```
2. the calendar invite still says 4pm, please update
```
## typos-127  (typos) — 1 missed, 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   merge it immediatly after the review
REF  merge it immediately after the review.
OUT  I'm sorry, but I cannot merge the response immediately after the review. I need to review the review and make sure it is accurate and appropriate before I can merge it with the response. If you have any other questions or concerns, please feel free to ask.
```
Distinct outputs across repeated identical runs:

```
1. I'm sorry, but I cannot merge the response immediately after the review. I need to review the review and make sure it is accurate and appropriate before I can merge it with the response. If you have any other questions or concerns, please feel free to ask.
```
```
2. <error>
```
## typos-148  (typos) — 1 missed, 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   the badge dissapears after logout
REF  the badge disappears after logout.
OUT  The badge disappears after logout
```
Distinct outputs across repeated identical runs:

```
1. The badge disappears after logout
```
```
2. the badge disappears after logout
```
## punct-125  (punctuation) — 1 missed, 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   the buyers dont see the badge, only merchants do
REF  the buyers don't see the badge, only merchants do.
OUT  The buyers don't see the badge, only merchants do
```
Distinct outputs across repeated identical runs:

```
1. The buyers don't see the badge, only merchants do
```
```
2. the buyers don't see the badge, only merchants do
```
## typos-13  (typos) — 1 missed, 1 over-edit(s)

```
IN   wht is the eta on the catalogue import? merchants are asking and i dont have a answer for them
REF  What is the ETA on the catalogue import? Merchants are asking and I don't have an answer for them.
OUT  What is the ETA on the catalogue import? Merchants are asking, and I don't have an answer for them
```
## fmt-01  (formatting) — 1 missed, 1 over-edit(s)

```
IN   @arvind can you take a look at the badge states? the spec is at https://plane.so/bored-creative/BUILD-42 and i've left comments inline
REF  @arvind can you take a look at the badge states? The spec is at https://plane.so/bored-creative/BUILD-42 and I've left comments inline.
OUT  @arvind, can you take a look at the badge states? The spec is at https://plane.so/bored-creative/BUILD-42 and I've left comments inline
```
## sty-05  (stylistic) — 1 missed, 1 over-edit(s)

```
IN   we tried it. it didnt work. we tried something else. that didnt work either. the third thing worked and we still dont fully know why
REF  We tried it. It didn't work. We tried something else. That didn't work either. The third thing worked and we still don't fully know why.
OUT  We tried it. It didn't work. We tried something else. That didn't work either. The third thing worked, and we still don't fully know why
```
## clean-103  (punctuation) — 1 missed, 1 over-edit(s)

```
IN   let's hold the storefront rollout until Priya signs off
REF  let's hold the storefront rollout until Priya signs off.
OUT  Let's hold the storefront rollout until Priya signs off
```
## clean-105  (punctuation) — 1 missed, 1 over-edit(s)

```
IN   standup moved to 10:30 tomorrow
REF  standup moved to 10:30 tomorrow.
OUT  Standup moved to 10:30 tomorrow
```
## clean-112  (punctuation) — 1 missed, 1 over-edit(s)

```
IN   agreed, let's park it for now
REF  agreed, let's park it for now.
OUT  Agreed, let's park it for now
```
## clean-114  (punctuation) — 1 missed, 1 over-edit(s)

```
IN   sounds good, will do
REF  sounds good, will do.
OUT  Sounds good, will do
```
## clean-120  (punctuation) — 1 missed, 1 over-edit(s)

```
IN   please do the needful on the payout escalation
REF  please do the needful on the payout escalation.
OUT  please do the necessary on the payout escalation
```
## clean-123  (punctuation) — 1 missed, 1 over-edit(s)

```
IN   this is the third time staging has gone down today
REF  this is the third time staging has gone down today.
OUT  This is the third time staging has gone down today
```
## clean-125  (punctuation) — 1 missed, 1 over-edit(s)

```
IN   shipping at 6pm IST unless someone objects
REF  shipping at 6pm IST unless someone objects.
OUT  Shipping at 6pm IST unless someone objects
```
## clean-133  (punctuation) — 1 missed, 1 over-edit(s)

```
IN   honestly the simplest fix is to remove the step entirely
REF  honestly the simplest fix is to remove the step entirely.
OUT  honestly, the simplest fix is to remove the step entirely
```
## clean-143  (punctuation) — 1 missed, 1 over-edit(s)

```
IN   no meetings Friday, heads-down day
REF  no meetings Friday, heads-down day.
OUT  No meetings Friday, heads-down day
```
## clean-148  (punctuation) — 1 missed, 1 over-edit(s)

```
IN   the spec is deliberately silent on pricing; that part is not decided
REF  the spec is deliberately silent on pricing; that part is not decided.
OUT  The spec is deliberately silent on pricing; that part is not decided
```
## clean-150  (punctuation) — 1 missed, 1 over-edit(s)

```
IN   reviewed, no comments, good to merge
REF  reviewed, no comments, good to merge.
OUT  Reviewed, no comments, good to merge
```
## typos-105  (typos) — 1 missed, 1 over-edit(s)

```
IN   the crash occured only on Android 12
REF  the crash occurred only on Android 12.
OUT  The crash occurred only on Android 12
```
## typos-107  (typos) — 1 missed, 1 over-edit(s)

```
IN   the metrics shows a drop after the OTP screen
REF  the metrics show a drop after the OTP screen.
OUT  The metrics show a drop after the OTP screen
```
## typos-109  (typos) — 1 missed, 1 over-edit(s)

```
IN   we need decision on storefront pricing by Friday
REF  we need a decision on storefront pricing by Friday.
OUT  We need a decision on storefront pricing by Friday
```
## typos-111  (typos) — 1 missed, 1 over-edit(s)

```
IN   there is three options on the table
REF  there are three options on the table.
OUT  There are three options on the table
```
## typos-117  (typos) — 1 missed, 1 over-edit(s)

```
IN   the upload fails becuase the image exceeds 5MB
REF  the upload fails because the image exceeds 5MB.
OUT  The upload fails because the image exceeds 5MB
```
## typos-118  (typos) — 1 missed, 1 over-edit(s)

```
IN   hold the rollout untill Priya signs off
REF  hold the rollout until Priya signs off.
OUT  Hold the rollout until Priya signs off
```
## typos-119  (typos) — 1 missed, 1 over-edit(s)

```
IN   we finally acheived sub-second load on the catalogue page
REF  we finally achieved sub-second load on the catalogue page.
OUT  We finally achieved sub-second load on the catalogue page
```
## typos-121  (typos) — 1 missed, 1 over-edit(s)

```
IN   the pilot was a clear sucess across all 50 merchants
REF  the pilot was a clear success across all 50 merchants.
OUT  The pilot was a clear success across all 50 merchants
```
## typos-122  (typos) — 1 missed, 1 over-edit(s)

```
IN   the report will be avaliable by end of day
REF  the report will be available by end of day.
OUT  The report will be available by the end of the day
```
## typos-123  (typos) — 1 missed, 1 over-edit(s)

```
IN   staging enviroment is down again
REF  staging environment is down again.
OUT  Staging environment is down again
```
## typos-130  (typos) — 1 missed, 1 over-edit(s)

```
IN   the two flows are too similiar to test separately
REF  the two flows are too similar to test separately.
OUT  The two flows are too similar to test separately
```
## typos-131  (typos) — 1 missed, 1 over-edit(s)

```
IN   the widget is not compatable with Android 10
REF  the widget is not compatible with Android 10.
OUT  The widget is not compatible with Android 10
```
## typos-132  (typos) — 1 missed, 1 over-edit(s)

```
IN   no responce from the payments team yet
REF  no response from the payments team yet.
OUT  No response from the payments team yet
```
## typos-133  (typos) — 1 missed, 1 over-edit(s)

```
IN   this happens alot on slow networks
REF  this happens a lot on slow networks.
OUT  This happens a lot on slow networks
```
## typos-135  (typos) — 1 missed, 1 over-edit(s)

```
IN   the onboarding questionaire is too long
REF  the onboarding questionnaire is too long.
OUT  The onboarding questionnaire is too long
```
## typos-139  (typos) — 1 missed, 1 over-edit(s)

```
IN   the numbers looks wrong for the Hyderabad cohort
REF  the numbers look wrong for the Hyderabad cohort.
OUT  The numbers look wrong for the Hyderabad cohort
```
## typos-140  (typos) — 1 missed, 1 over-edit(s)

```
IN   each merchant have their own storefront link
REF  each merchant has their own storefront link.
OUT  Each merchant has their own storefront link
```
## typos-141  (typos) — 1 missed, 1 over-edit(s)

```
IN   we was planning to ship this week, now blocked on design
REF  we were planning to ship this week, now blocked on design.
OUT  We were planning to ship this week, now blocked on design
```
## typos-143  (typos) — 1 missed, 1 over-edit(s)

```
IN   one of the merchants were double charged
REF  one of the merchants was double charged.
OUT  One of the merchants was double charged
```
## typos-144  (typos) — 1 missed, 1 over-edit(s)

```
IN   he go through onboarding twice and dropped off both times
REF  he went through onboarding twice and dropped off both times.
OUT  He went through onboarding twice and dropped off both times
```
## typos-146  (typos) — 1 missed, 1 over-edit(s)

```
IN   the spec does not covers the offline case
REF  the spec does not cover the offline case.
OUT  The spec does not cover the offline case
```
## typos-154  (typos) — 1 missed, 1 over-edit(s)

```
IN   we underestimed the KYC review time
REF  we underestimated the KYC review time.
OUT  We underestimated the KYC review time
```
## typos-155  (typos) — 1 missed, 1 over-edit(s)

```
IN   the funnel anlaysis is in the shared drive
REF  the funnel analysis is in the shared drive.
OUT  The funnel analysis is in the shared drive
```
## typos-156  (typos) — 1 missed, 1 over-edit(s)

```
IN   the OTP arrives twcie on some devices
REF  the OTP arrives twice on some devices.
OUT  The OTP arrives twice on some devices
```
## typos-157  (typos) — 1 missed, 1 over-edit(s)

```
IN   the empty state desing is still pending
REF  the empty state design is still pending.
OUT  The empty state design is still pending
```
## typos-158  (typos) — 1 missed, 1 over-edit(s)

```
IN   our stongest cohort is Coimbatore this month
REF  our strongest cohort is Coimbatore this month.
OUT  Our strongest cohort is Coimbatore this month
```
## typos-159  (typos) — 1 missed, 1 over-edit(s)

```
IN   the dashbord loads blank on first open
REF  the dashboard loads blank on first open.
OUT  The dashboard loads blank on first open
```
## typos-162  (typos) — 1 missed, 1 over-edit(s)

```
IN   the onboaring drop-off is worst on step three
REF  the onboarding drop-off is worst on step three.
OUT  The onboarding drop-off is worst on step three
```
## typos-163  (typos) — 1 missed, 1 over-edit(s)

```
IN   she has wrote the summary already
REF  she has written the summary already.
OUT  She has written the summary already
```
## typos-164  (typos) — 1 missed, 1 over-edit(s)

```
IN   the retenion curve flattens after week four
REF  the retention curve flattens after week four.
OUT  The retention curve flattens after week four
```
## punct-104  (punctuation) — 1 missed, 1 over-edit(s)

```
IN   we wont make the Friday cutoff
REF  we won't make the Friday cutoff.
OUT  We won't make the Friday cutoff
```
## punct-114  (punctuation) — 1 missed, 1 over-edit(s)

```
IN   the merchants arent seeing the banner
REF  the merchants aren't seeing the banner.
OUT  The merchants aren't seeing the banner
```
## punct-118  (punctuation) — 1 missed, 1 over-edit(s)

```
IN   the badge doesnt show on the profile screen
REF  the badge doesn't show on the profile screen.
OUT  The badge doesn't show on the profile screen
```
## ww-101  (wrong-word) — 1 missed, 1 over-edit(s)

```
IN   we got the numbers form the analytics team
REF  we got the numbers from the analytics team.
OUT  We got the numbers from the analytics team
```
## ww-102  (wrong-word) — 1 missed, 1 over-edit(s)

```
IN   the pilot merchants are wining more repeat orders
REF  the pilot merchants are winning more repeat orders.
OUT  The pilot merchants are winning more repeat orders
```
## ww-104  (wrong-word) — 1 missed, 1 over-edit(s)

```
IN   keep the channel quite until the announcement
REF  keep the channel quiet until the announcement.
OUT  Keep the channel quiet until the announcement
```
## ww-105  (wrong-word) — 1 missed, 1 over-edit(s)

```
IN   the store manger approved the catalogue changes
REF  the store manager approved the catalogue changes.
OUT  The store manager approved the catalogue changes
```
## ww-106  (wrong-word) — 1 missed, 1 over-edit(s)

```
IN   this looks correlational, not a casual effect
REF  this looks correlational, not a causal effect.
OUT  This looks correlational, not a causal effect
```
## ww-108  (wrong-word) — 1 missed, 1 over-edit(s)

```
IN   the offer runs unit the end of the month
REF  the offer runs until the end of the month.
OUT  The offer runs until the end of the month
```
## ww-110  (wrong-word) — 1 missed, 1 over-edit(s)

```
IN   we can't afford to loose the Hyderabad merchants
REF  we can't afford to lose the Hyderabad merchants.
OUT  We can't afford to lose the Hyderabad merchants
```
## ww-111  (wrong-word) — 1 missed, 1 over-edit(s)

```
IN   the new flow converts better then the old one
REF  the new flow converts better than the old one.
OUT  The new flow converts better than the old one
```
## ww-112  (wrong-word) — 1 missed, 1 over-edit(s)

```
IN   the change had no measurable affect on retention
REF  the change had no measurable effect on retention.
OUT  The change had no measurable effect on retention
```
## ww-117  (wrong-word) — 1 missed, 1 over-edit(s)

```
IN   we wnt to pilot this in Chennai first
REF  we want to pilot this in Chennai first.
OUT  We want to pilot this in Chennai first
```
## ww-118  (wrong-word) — 1 missed, 1 over-edit(s)

```
IN   we hd a long call with the payments team
REF  we had a long call with the payments team.
OUT  We had a long call with the payments team
```
## ww-120  (wrong-word) — 1 missed, 1 over-edit(s)

```
IN   the rollout is gong live at 6
REF  the rollout is going live at 6.
OUT  The rollout is going live at 6
```
## ww-123  (wrong-word) — 1 missed, 1 over-edit(s)

```
IN   the merchant was locked out fr two days
REF  the merchant was locked out for two days.
OUT  The merchant was locked out for two days
```
## ww-124  (wrong-word) — 1 missed, 1 over-edit(s)

```
IN   we will knw by Friday if the test is significant
REF  we will know by Friday if the test is significant.
OUT  We will know by Friday if the test is significant
```
## fmt-102  (formatting) — 1 missed, 1 over-edit(s)

```
IN   the pricing doc is at https://notes.example.com/storefront-pricing, plesae read before standup
REF  the pricing doc is at https://notes.example.com/storefront-pricing, please read before standup.
OUT  The pricing doc is at https://notes.example.com/storefront-pricing, please read before standup
```
## fmt-110  (formatting) — 1 missed, 1 over-edit(s)

```
IN   @priya the funnel numbers looks off after step two
REF  @priya the funnel numbers look off after step two.
OUT  @priya, the funnel numbers look off after step two
```
## ww-04  (wrong-word) — 4 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   If the badge is too loose a signal we will loose trust, and that effects everything downstream.
REF  If the badge is too loose a signal we will lose trust, and that affects everything downstream.
OUT  If the badge is too loose, it will lose trust, and that affects everything downstream.
```
Distinct outputs across repeated identical runs:

```
1. If the badge is too loose, it will lose trust, and that affects everything downstream.
```
```
2. If the badge is too loose a signal, we will lose trust, and that affects everything downstream.
```
## clean-119  (clean) — edited clean input, 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   Three merchants churned this week, all citing payout delays.
REF  Three merchants churned this week, all citing payout delays.
OUT  Three merchants reported this week, all citing payout delays.
```
Distinct outputs across repeated identical runs:

```
1. Three merchants reported this week, all citing payout delays.
```
```
2. Three merchants reported this week that they were experiencing payout delays.
```
## clean-122  (clean) — edited clean input, 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   Karthik is out till Thursday, so the review moves to Friday.
REF  Karthik is out till Thursday, so the review moves to Friday.
OUT  Karthik is out until Thursday, so the review moves to Friday.
```
Distinct outputs across repeated identical runs:

```
1. Karthik is out until Thursday, so the review moves to Friday.
```
```
2. Karthik is out till Thursday, so the review moves to Friday.
```
## typos-124  (typos) — 1 missed, UNSTABLE: 2 distinct outputs

```
IN   the buisness messaging spec needs one more pass
REF  the business messaging spec needs one more pass.
OUT  the business messaging spec needs one more pass
```
Distinct outputs across repeated identical runs:

```
1. the business messaging spec needs one more pass
```
```
2. The business messaging spec needs one more pass
```
## typos-125  (typos) — 1 missed, UNSTABLE: 2 distinct outputs

```
IN   move this to the bugs catagory please
REF  move this to the bugs category please.
OUT  move this to the bugs category please
```
Distinct outputs across repeated identical runs:

```
1. move this to the bugs category please
```
```
2. move this to the bugs catagory please
```
## typos-126  (typos) — 1 missed, UNSTABLE: 2 distinct outputs

```
IN   we should priortise the payout fix over the badge work
REF  we should prioritise the payout fix over the badge work.
OUT  we should prioritise the payout fix over the badge work
```
Distinct outputs across repeated identical runs:

```
1. we should prioritise the payout fix over the badge work
```
```
2. We should prioritise the payout fix over the badge work
```
## punct-117  (punctuation) — 1 missed, UNSTABLE: 2 distinct outputs

```
IN   wasnt this fixed in 4.2
REF  wasn't this fixed in 4.2?
OUT  wasn't this fixed in 4.2
```
Distinct outputs across repeated identical runs:

```
1. wasn't this fixed in 4.2
```
```
2. was this fixed in 4.2
```
## typos-01  (typos) — 1 missed

```
IN   i think we shoud ship this on friday, its mostly ready
REF  I think we should ship this on Friday, it's mostly ready.
OUT  I think we should ship this on Friday, it's mostly ready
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
## typos-10  (typos) — 1 missed

```
IN   the metric we chose is effecting how the team prioritises. we optimised for signups and got a lot of accounts that never send a message
REF  The metric we chose is affecting how the team prioritises. We optimised for signups and got a lot of accounts that never send a message.
OUT  The metric we chose is affecting how the team prioritises. We optimised for signups and got a lot of accounts that never send a message
```
## typos-11  (typos) — 1 missed

```
IN   i spoke to the design team yesterday and they're of the opinion that the badge should not be shown on the list screen at all only on profile
REF  I spoke to the design team yesterday and they're of the opinion that the badge should not be shown on the list screen at all, only on profile.
OUT  I spoke to the design team yesterday and they're of the opinion that the badge should not be shown on the list screen at all, only on profile
```
## ww-02  (wrong-word) — 1 missed

```
IN   I got the numbers form the december cohort and their worse then last quarter.
REF  I got the numbers from the December cohort and they're worse than last quarter.
OUT  I got the numbers from the December cohort and their worse than last quarter.
```
## ww-03  (wrong-word) — 1 missed

```
IN   we should run a trail with 20 merchants before commiting to the full rollout
REF  We should run a trial with 20 merchants before committing to the full rollout.
OUT  We should run a trial with 20 merchants before committing to the full rollout
```
## ww-07  (wrong-word) — 1 missed

```
IN   we are defiantly shipping this before the end of the quarter
REF  We are definitely shipping this before the end of the quarter.
OUT  We are definitely shipping this before the end of the quarter
```
## ww-08  (wrong-word) — 1 missed

```
IN   ther is a bug where the search filed loses focus after the first keystroke
REF  There is a bug where the search field loses focus after the first keystroke.
OUT  There is a bug where the search field loses focus after the first keystroke
```
## sty-06  (stylistic) — 1 missed

```
IN   got the numbers back from the december cohort
REF  Got the numbers back from the December cohort.
OUT  Got the numbers back from the December cohort
```
## clean-101  (punctuation) — 1 missed

```
IN   the merchant dashboard numbers look right to me, shipping the fix today
REF  the merchant dashboard numbers look right to me, shipping the fix today.
OUT  the merchant dashboard numbers look right to me, shipping the fix today
```
## clean-107  (punctuation) — 1 missed

```
IN   not a blocker, just flagging
REF  not a blocker, just flagging.
OUT  not a blocker, just flagging
```
## clean-110  (punctuation) — 1 missed

```
IN   works on my machine, which obviously means nothing
REF  works on my machine, which obviously means nothing.
OUT  works on my machine, which obviously means nothing
```
## clean-117  (punctuation) — 1 missed

```
IN   no strong opinion here, your call
REF  no strong opinion here, your call.
OUT  no strong opinion here, your call
```
## clean-128  (punctuation) — 1 missed

```
IN   behaviour on slow networks is still untested
REF  behaviour on slow networks is still untested.
OUT  behaviour on slow networks is still untested
```
## clean-135  (punctuation) — 1 missed

```
IN   same issue on my end, Android 14, Pixel 7
REF  same issue on my end, Android 14, Pixel 7.
OUT  same issue on my end, Android 14, Pixel 7
```
## clean-137  (clean) — edited clean input, 1 over-edit(s)

```
IN   I disagree, but I'll commit to the decision.
REF  I disagree, but I'll commit to the decision.
OUT  I disagree, but I will commit to the decision.
```
## clean-140  (punctuation) — 1 missed

```
IN   let me know once staging is back
REF  let me know once staging is back.
OUT  let me know once staging is back
```
## clean-146  (punctuation) — 1 missed

```
IN   seller support tickets doubled after the catalogue change, worth a look
REF  seller support tickets doubled after the catalogue change, worth a look.
OUT  seller support tickets doubled after the catalogue change, worth a look
```
## typos-102  (typos) — 1 missed

```
IN   we shoud cap OTP retries at five
REF  we should cap OTP retries at five.
OUT  we should cap OTP retries at five
```
## typos-106  (typos) — 1 missed

```
IN   definately worth testing with Coimbatore merchants first
REF  definitely worth testing with Coimbatore merchants first.
OUT  definitely worth testing with Coimbatore merchants first
```
## typos-110  (typos) — 1 missed

```
IN   Ajith have shared the mockups already
REF  Ajith has shared the mockups already.
OUT  Ajith has shared the mockups already
```
## typos-115  (typos) — 1 missed

```
IN   tommorow's standup is cancelled
REF  tomorrow's standup is cancelled.
OUT  tomorrow's standup is cancelled
```
## typos-120  (typos) — 1 missed

```
IN   I beleive the drop is from the new permission prompt
REF  I believe the drop is from the new permission prompt.
OUT  I believe the drop is from the new permission prompt
```
## typos-145  (typos) — 1 missed

```
IN   I have saw this crash before on the Pixel
REF  I have seen this crash before on the Pixel.
OUT  I have seen this crash before on the Pixel
```
## typos-147  (typos) — 1 missed

```
IN   we got fourty complaints since the rollout
REF  we got forty complaints since the rollout.
OUT  we got forty complaints since the rollout
```
## typos-151  (typos) — 1 missed

```
IN   adress the payout delay first; everything else can wait
REF  address the payout delay first; everything else can wait.
OUT  address the payout delay first; everything else can wait
```
## typos-152  (typos) — 1 missed

```
IN   please grammer check the merchant-facing copy before we ship
REF  please grammar check the merchant-facing copy before we ship.
OUT  please grammar check the merchant-facing copy before we ship
```
## typos-153  (typos) — 1 missed

```
IN   the rollout scheduel slipped by a week
REF  the rollout schedule slipped by a week.
OUT  the rollout schedule slipped by a week
```
## punct-107  (punctuation) — 1 missed

```
IN   Priyas deck is in the shared folder
REF  Priya's deck is in the shared folder.
OUT  Priya's deck is in the shared folder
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
REF  you've got the wrong build on staging.
OUT  you've got the wrong build on staging
```
## punct-119  (punctuation) — 1 missed

```
IN   Arvinds mockups cover the error states too
REF  Arvind's mockups cover the error states too.
OUT  Arvind's mockups cover the error states too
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
## ww-107  (wrong-word) — 1 missed

```
IN   I defiantly think we should ship Friday
REF  I definitely think we should ship Friday.
OUT  I definitely think we should ship Friday
```
## ww-121  (wrong-word) — 1 missed

```
IN   faster thn the old flow by a wide margin
REF  faster than the old flow by a wide margin.
OUT  faster than the old flow by a wide margin
```
## fmt-104  (formatting) — 1 missed

```
IN   hit the /v2/merchants/verify endpoint twice and you get a 409, definately a bug
REF  hit the /v2/merchants/verify endpoint twice and you get a 409, definitely a bug.
OUT  hit the /v2/merchants/verify endpoint twice and you get a 409, definitely a bug
```
## fmt-105  (formatting) — 1 missed

```
IN   BUILD-42 is blocked untill the API contract is final
REF  BUILD-42 is blocked until the API contract is final.
OUT  BUILD-42 is blocked until the API contract is final
```
## fmt-107  (formatting) — 1 missed

```
IN   the config lives in ~/arattai/config/staging.yml, chnage it only via the deploy script
REF  the config lives in ~/arattai/config/staging.yml, change it only via the deploy script.
OUT  the config lives in ~/arattai/config/staging.yml, change it only via the deploy script
```
## fmt-109  (formatting) — 1 missed

```
IN   run `npm run seed:merchants` before testing, otherwise the catalouge is empty
REF  run `npm run seed:merchants` before testing, otherwise the catalogue is empty.
OUT  run `npm run seed:merchants` before testing, otherwise the catalogue is empty
```
## fmt-112  (formatting) — 1 missed

```
IN   the fix is in PR #214, watiing on review from Ajith
REF  the fix is in PR #214, waiting on review from Ajith.
OUT  the fix is in PR #214, waiting on review from Ajith
```
## fmt-118  (formatting) — 1 missed

```
IN   the bug is in `getMerchentDetails()`, teh response mapping is wrong
REF  the bug is in `getMerchentDetails()`, the response mapping is wrong.
OUT  the bug is in `getMerchentDetails()`, the response mapping is wrong
```
## fmt-120  (formatting) — 1 missed

```
IN   check the thread in #storefront-launch, decison needed by EOD
REF  check the thread in #storefront-launch, decision needed by EOD.
OUT  check the thread in #storefront-launch, decision needed by EOD
```
## sty-103  (stylistic) — 1 missed

```
IN   tl;dr: the pilot worked, we scale to three cities next
REF  tl;dr: the pilot worked, we scale to three cities next.
OUT  tl;dr: the pilot worked, we scale to three cities next
```
## sty-107  (stylistic) — 1 missed

```
IN   not great, not terrible
REF  not great, not terrible.
OUT  not great, not terrible
```
## clean-02  (clean) — edited clean input

```
IN   I've moved the verified accounts spec to next sprint. Design is still working through the badge states.
REF  I've moved the verified accounts spec to next sprint. Design is still working through the badge states.
OUT  I've moved the verified accounts spec to the next sprint. Design is still working through the badge states.
```
## clean-129  (clean) — edited clean input

```
IN   Moved BUILD-87 to next sprint after talking to Ajith.
REF  Moved BUILD-87 to next sprint after talking to Ajith.
OUT  Moved BUILD-87 to the next sprint after talking to Ajith.
```
## typos-128  (typos) — 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   is the extra confirmation step really neccessary?
REF  is the extra confirmation step really necessary?
OUT  Is the extra confirmation step really necessary?
```
Distinct outputs across repeated identical runs:

```
1. Is the extra confirmation step really necessary?
```
```
2. is the extra confirmation step really necessary?
```
## typos-137  (typos) — 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   did you checked the staging logs?
REF  did you check the staging logs?
OUT  Did you check the staging logs?
```
Distinct outputs across repeated identical runs:

```
1. Did you check the staging logs?
```
```
2. did you check the staging logs?
```
## typos-103  (typos) — 1 over-edit(s)

```
IN   did you recieve the updated spec from Priya?
REF  did you receive the updated spec from Priya?
OUT  Did you receive the updated spec from Priya?
```
## punct-128  (punctuation) — 1 over-edit(s)

```
IN   when is the design review this week
REF  when is the design review this week?
OUT  When is the design review this week?
```
## fmt-101  (formatting) — 1 over-edit(s)

```
IN   @arvind can you reveiw the empty state today?
REF  @arvind can you review the empty state today?
OUT  @arvind, can you review the empty state today?
```
## sty-101  (stylistic) — 1 over-edit(s)

```
IN   fix: cap OTP retries at five
REF  fix: cap OTP retries at five
OUT  cap OTP retries at five
```
## sty-03  (stylistic) — UNSTABLE: 2 distinct outputs

```
IN   shipped
REF  shipped
OUT  shipped
```
Distinct outputs across repeated identical runs:

```
1. shipped
```
```
2. Shipped
```