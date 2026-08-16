# keeps-unknown-words — failures

## long-01  (long) — TRUNCATED 1964 -> 126 chars, 5 wrong fix(es), 328 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   The verified accounts problem is not a design problem, its a positioning problem, and we keep trying to solve it with design.

Every time we run the study the same thing comes back. People can see the badge. They can find it. They can even tell you which accounts have it and which dont. What they cannot tell you is what it means, and more importantly they cannot tell you what changes for them if they get one. That gap is were the feature is failing, and no amount of badge iteration closes it.

We have redesigned the badge three times now. Blue check, then a shield, then the current filled circle. Each redesign came out of a study that said people didnt understand it, and each time we treated understanding as a visual problem. It isnt. A symbol can tell you that a distinction exists. It cannot tell you what the distinction is for.

The merchants who do understand it all learned the same way, which is that somebody told them. Either sales walked them through it or another merchant explained it in a group. Nobody learned it from the product. That is a fairly damning finding for a feature we have shipped three versions of.

So the proposal is to stop iterating on the mark and start iterating on the moment. Right now verification is something you discover in settings, apply for, and then wait on. There is no point in that sequence where the product explains the value, because we assumed the badge would do that work. It never did.

What I want to test next quarter is a version where the badge is the last thing we build rather than the first. Start with the merchant profile, make the difference between a verified and unverified profile obvious in what the profile can actually do, and only then attach a symbol to it. If the difference is real, the symbol becomes shorthand for something people already understand. If the difference isnt real, no symbol was ever going to save it, and we should know that before we spend another quarter on it.
REF  The verified accounts problem is not a design problem, it's a positioning problem, and we keep trying to solve it with design.

Every time we run the study the same thing comes back. People can see the badge. They can find it. They can even tell you which accounts have it and which don't. What they cannot tell you is what it means, and more importantly they cannot tell you what changes for them if they get one. That gap is where the feature is failing, and no amount of badge iteration closes it.

We have redesigned the badge three times now. Blue check, then a shield, then the current filled circle. Each redesign came out of a study that said people didn't understand it, and each time we treated understanding as a visual problem. It isn't. A symbol can tell you that a distinction exists. It cannot tell you what the distinction is for.

The merchants who do understand it all learned the same way, which is that somebody told them. Either sales walked them through it or another merchant explained it in a group. Nobody learned it from the product. That is a fairly damning finding for a feature we have shipped three versions of.

So the proposal is to stop iterating on the mark and start iterating on the moment. Right now verification is something you discover in settings, apply for, and then wait on. There is no point in that sequence where the product explains the value, because we assumed the badge would do that work. It never did.

What I want to test next quarter is a version where the badge is the last thing we build rather than the first. Start with the merchant profile, make the difference between a verified and unverified profile obvious in what the profile can actually do, and only then attach a symbol to it. If the difference is real, the symbol becomes shorthand for something people already understand. If the difference isn't real, no symbol was ever going to save it, and we should know that before we spend another quarter on it.
OUT  The verified accounts problem is not a design problem, it's a positioning problem, and we keep trying to solve it with design.
```
Distinct outputs across repeated identical runs:

```
1. The verified accounts problem is not a design problem, it's a positioning problem, and we keep trying to solve it with design.
```
```
2. The verified accounts problem is not a design problem, its a positioning problem, and we keep trying to solve it with design. Every time we run the study the same thing comes back. People can see the badge. They can find it. They can even tell you which accounts have it and which dont. What they cannot tell you is what it means, and more importantly they cannot tell you what changes for them if they get one. That gap is where the feature is failing, and no amount of badge iteration closes it. We have redesigned the badge three times now. Blue check, then a shield, then the current filled circle. Each redesign came out of a study that said people didnt understand it, and each time we treated understanding as a visual problem. It isnt. A symbol can tell you that a distinction exists. It cannot tell you what the distinction is for. The merchants who do understand it all learned the same way, which is that somebody told them. Either sales walked them through it or another merchant explained it in a group. Nobody learned it from the product. That is a fairly damning finding for a feature we have shipped three versions of. So the proposal is to stop iterating on the mark and start iterating on the moment. Right now verification is something you discover in settings, apply for, and then wait on. There is no point in that sequence where the product explains the value, because we assumed the badge would do that work. It never did. What I want to test next quarter is a version where the badge is the last thing we build rather than the first. Start with the merchant profile, make the difference between a verified and unverified profile obvious in what the profile can actually do, and only then attach a symbol to it. If the difference is real, the symbol becomes shorthand for something people already understand. If the difference isnt real, no symbol was ever going to save it, and we should know that before we spend another quarter on it.
```
## typos-06  (typos) — 4 wrong fix(es), 16 over-edit(s)

```
IN   the storefront api is returning 404 for merchants with no products, which is wrong. it shoud return an empty array
REF  The storefront API is returning 404 for merchants with no products, which is wrong. It should return an empty array
OUT  response format in json. name: CorrectionResult schema: {
```
## typos-16  (typos) — REFUSED by guardrails

```
IN   Their going to push back on the timeline, and honestly theyre right too. We havent scoped the migration properly.
REF  They're going to push back on the timeline, and honestly they're right. We haven't scoped the migration properly.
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
## fmt-07  (formatting) — 3 wrong fix(es), 7 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   the endpoint is GET /v2/merchants/{id}/products and it takes ?limit= and ?cursor=. dont use the v1 one, its deprecated
REF  The endpoint is GET /v2/merchants/{id}/products and it takes ?limit= and ?cursor=. Don't use the v1 one, it's deprecated
OUT  GET /v2/merchants/{id}/products and it takes ?limit= and ?cursor=.
```
Distinct outputs across repeated identical runs:

```
1. GET /v2/merchants/{id}/products and it takes ?limit= and ?cursor=.
```
```
2. GET /v2/merchants/{id}/products and it takes ?limit= and ?cursor=. dont use the v1 one, its deprecated
```
## ww-01  (wrong-word) — 2 wrong fix(es), 1 missed, 1 over-edit(s)

```
IN   The clause you told me to remove is wining - arguable. Because the score which demotes my mode is written specifically when the PRD hd that as a reuirement. I am not gong to wat tanglish thngs in the output that I'm going to use this tool on.
REF  The clause you told me to remove is winning - arguable. Because the score which demotes my mode is written specifically when the PRD had that as a requirement. I am not going to want tanglish things in the output that I'm going to use this tool on.
OUT  The clause you told me to remove is arguable. Because the score which demotes my mode is written specifically when the PRD hd that as a requirement. I am not going to watch tanglish things in the output that I'm going to use this tool on.
```
## typos-04  (typos) — 2 wrong fix(es), UNSTABLE: 2 distinct outputs

```
IN   there is two issues with the current design. first the badge is to small, second nobody knows what it means
REF  There are two issues with the current design. First, the badge is too small; second, nobody knows what it means
OUT  There are two issues with the current design. First, the badge is too small. Second, nobody knows what it means
```
Distinct outputs across repeated identical runs:

```
1. There are two issues with the current design. First, the badge is too small. Second, nobody knows what it means
```
```
2. There are two issues with the current design. First, the badge is too small. Second, nobody knows what it means.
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
2. Shipped it! Activation is up 4 points, let's see if it holds through the weekend
```
## typos-15  (typos) — 5 missed

```
IN   adding the retry logic fixed the send failures but now the message shows as sent twice occasionaly, needs a idempotency key
REF  Adding the retry logic fixed the send failures, but now the message occasionally shows as sent twice. It needs an idempotency key
OUT  adding the retry logic fixed the send failures but now the message shows as sent twice occasionaly, needs a idempotency key
```
## clean-03  (clean) — edited clean input, 14 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   Can you check whether the storefront API returns an empty array or a 404 when a merchant has no products?
REF  Can you check whether the storefront API returns an empty array or a 404 when a merchant has no products?
OUT  When a merchant has no products, the storefront API returns a 404 response.
```
Distinct outputs across repeated identical runs:

```
1. When a merchant has no products, the storefront API returns a 404 response.
```
```
2. When a merchant has no products, the storefront API returns a 404 response instead of an empty array.
```
## fmt-06  (formatting) — 4 missed, 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   **Decision:** we are not shipping per-app rules in v1. the gesture has to stay a gesture, the moment it needs a menu its not faster than opening a chat window
REF  **Decision:** We are not shipping per-app rules in v1. The gesture has to stay a gesture; the moment it needs a menu it's not faster than opening a chat window
OUT  we are not shipping per-app rules in v1. the gesture has to stay a gesture, the moment it needs a menu its not faster than opening a chat window
```
Distinct outputs across repeated identical runs:

```
1. we are not shipping per-app rules in v1. the gesture has to stay a gesture, the moment it needs a menu its not faster than opening a chat window
```
```
2. we are not shipping per-app rules in v1. the gesture has to stay a gesture, the moment it needs a menu it is not faster than opening a chat window
```
## ww-11  (wrong-word) — 1 wrong fix(es), 1 missed

```
IN   the PRD hd that as a requirement but the constraint ws never actually tested
REF  The PRD had that as a requirement but the constraint was never actually tested
OUT  the PRD HD that was as a requirement but the constraint was never actually tested
```
## ww-09  (wrong-word) — 1 wrong fix(es), 2 over-edit(s)

```
IN   park the discovery work unit somebody actually asks for it
REF  Park the discovery work until somebody actually asks for it
OUT  Park the Discovery Work Unit somebody actually asks for it
```
## long-02  (long) — 1 wrong fix(es), UNSTABLE: 2 distinct outputs

```
IN   Notes from the merchant interviews, twelve sessions over three weeks, all Chennai and Coimbatore, all running a business that already sells through some combination of Instagram, WhatsApp and walking into the shop.

The headline is that none of them think of themselves as having an online store. They think of themselves as having customers who happen to message them. That distinction sounds like semantics and it isnt, because every piece of software we have shown them assumes the first framing. Catalogue, inventory, storefront, cart. Those words describe a shop that exists on the internet. What these merchants have is a conversation that occasionally becomes a sale.

Second finding, and this one surprised me. Nine of the twelve had already built something that functions as a catalogue. Not in any tool we make. In a spreadsheet, or in a WhatsApp broadcast list, or in one case a Google Doc with photos pasted in that she sends as a PDF. They built it because customers kept asking the same question, which is what do you have, and answering that question forty times a day was eating their morning.

So the demand is real and the workaround is universal. That is usually the strongest signal you get in this kind of research. The thing they built themselves tells you what the product should do far more reliably than what they say they want when you ask them directly.

What the workarounds have in common is worth listing. They are all a single artifact that can be sent. Not browsed, sent. The merchant does not want the customer to explore, they want to answer a question and get back to the conversation. Every one of them is manually curated rather than complete, because the point is not to list the inventory, its to show the six things worth showing this week. And all of them are casual about accuracy in a way that would horrify anybody who has built commerce software. Prices are out of date. Sold items are still in the list. Nobody minded, because the conversation corrects it.

That last point is the one I keep coming back to. We have been designing for correctness. A catalogue that is wrong is a bug, so we built sync, and stock counts, and a publish flow that stops you shipping something incomplete. But the merchants are not optimising for correctness, they are optimising for speed of reply. A slightly wrong answer in ten seconds beats a perfect answer in ten minutes, because the customer is on the other end waiting and attention is the scarce thing, not accuracy.

Third finding, on pricing. Nobody objected to a fee. Several of them asked what it would cost before I brought it up, which usually means they have already decided it is worth something. What they objected to, strongly and unprompted, was a per-transaction cut. Two of them had left another platform over exactly that. The mental model is that the customer is theirs, the relationship is theirs, and a platform taking a percentage of a sale it did not create feels like rent rather than a service. A flat monthly number did not trigger any of that, even at a similar effective cost.

The fourth thing is less a finding than an absence. Not one of them mentioned discovery. We have spent a lot of roadmap arguing about whether merchants should be findable by customers who dont already know them, and it is simply not a problem they have. Their customers know them. They came from a physical shop, or a neighbour, or a group. Search is our idea, not theirs.

What I would take into the spec from this. Build the sendable artifact first, not the storefront. Make curation the default and completeness the option, which is the inverse of what we have designed so far. Charge monthly and never per transaction. And park discovery until somebody asks for it, which on this evidence may be never.

Caveat worth stating plainly. Twelve merchants in two cities is not a sample, it is a set of anecdotes with a consistent shape. The pricing finding in particular deserves a proper test before we build a business model on it.
REF  Notes from the merchant interviews, twelve sessions over three weeks, all Chennai and Coimbatore, all running a business that already sells through some combination of Instagram, WhatsApp and walking into the shop.

The headline is that none of them think of themselves as having an online store. They think of themselves as having customers who happen to message them. That distinction sounds like semantics and it isn't, because every piece of software we have shown them assumes the first framing. Catalogue, inventory, storefront, cart. Those words describe a shop that exists on the internet. What these merchants have is a conversation that occasionally becomes a sale.

Second finding, and this one surprised me. Nine of the twelve had already built something that functions as a catalogue. Not in any tool we make. In a spreadsheet, or in a WhatsApp broadcast list, or in one case a Google Doc with photos pasted in that she sends as a PDF. They built it because customers kept asking the same question, which is what do you have, and answering that question forty times a day was eating their morning.

So the demand is real and the workaround is universal. That is usually the strongest signal you get in this kind of research. The thing they built themselves tells you what the product should do far more reliably than what they say they want when you ask them directly.

What the workarounds have in common is worth listing. They are all a single artifact that can be sent. Not browsed, sent. The merchant does not want the customer to explore, they want to answer a question and get back to the conversation. Every one of them is manually curated rather than complete, because the point is not to list the inventory, it's to show the six things worth showing this week. And all of them are casual about accuracy in a way that would horrify anybody who has built commerce software. Prices are out of date. Sold items are still in the list. Nobody minded, because the conversation corrects it.

That last point is the one I keep coming back to. We have been designing for correctness. A catalogue that is wrong is a bug, so we built sync, and stock counts, and a publish flow that stops you shipping something incomplete. But the merchants are not optimising for correctness, they are optimising for speed of reply. A slightly wrong answer in ten seconds beats a perfect answer in ten minutes, because the customer is on the other end waiting and attention is the scarce thing, not accuracy.

Third finding, on pricing. Nobody objected to a fee. Several of them asked what it would cost before I brought it up, which usually means they have already decided it is worth something. What they objected to, strongly and unprompted, was a per-transaction cut. Two of them had left another platform over exactly that. The mental model is that the customer is theirs, the relationship is theirs, and a platform taking a percentage of a sale it did not create feels like rent rather than a service. A flat monthly number did not trigger any of that, even at a similar effective cost.

The fourth thing is less a finding than an absence. Not one of them mentioned discovery. We have spent a lot of roadmap arguing about whether merchants should be findable by customers who don't already know them, and it is simply not a problem they have. Their customers know them. They came from a physical shop, or a neighbour, or a group. Search is our idea, not theirs.

What I would take into the spec from this. Build the sendable artifact first, not the storefront. Make curation the default and completeness the option, which is the inverse of what we have designed so far. Charge monthly and never per transaction. And park discovery until somebody asks for it, which on this evidence may be never.

Caveat worth stating plainly. Twelve merchants in two cities is not a sample, it is a set of anecdotes with a consistent shape. The pricing finding in particular deserves a proper test before we build a business model on it.
OUT  Notes from the merchant interviews, twelve sessions over three weeks, all Chennai and Coimbatore, all running a business that already sells through some combination of Instagram, WhatsApp and walking into the shop. The headline is that none of them think of themselves as having an online store. They think of themselves as having customers who happen to message them. That distinction sounds like semantics and it isn't, because every piece of software we have shown them assumes the first framing. Catalogue, inventory, storefront, cart. Those words describe a shop that exists on the internet. What these merchants have is a conversation that occasionally becomes a sale. Second finding, and this one surprised me. Nine of the twelve had already built something that functions as a catalogue. Not in any tool we make. In a spreadsheet, or in a WhatsApp broadcast list, or in one case a Google Doc with photos pasted in that she sends as a PDF. They built it because customers kept asking the same question, which is what do you have, and answering that question forty times a day was eating their morning. So the demand is real and the workaround is universal. That is usually the strongest signal you get in this kind of research. The thing they built themselves tells you what the product should do far more reliably than what they say they want when you ask them directly. What the workarounds have in common is worth listing. They are all a single artifact that can be sent. Not browsed, sent. The merchant does not want the customer to explore, they want to answer a question and get back to the conversation. Every one of them is manually curated rather than complete, because the point is not to list the inventory, it is to show the six things worth showing this week. And all of them are casual about accuracy in a way that would horrify anybody who has built commerce software. Prices are out of date. Sold items are still in the list. Nobody minded, because the conversation corrects it. That last point is the one I keep coming back to. We have been designing for correctness. A catalogue that is wrong is a bug, so we built sync, and stock counts, and a publish flow that stops you shipping something incomplete. But the merchants are not optimising for correctness, they are optimising for speed of reply. A slightly wrong answer in ten seconds beats a perfect answer in ten minutes, because the customer is on the other end waiting and attention is the scarce thing, not accuracy. Third finding, on pricing. Nobody objected to a fee. Several of them asked what it would cost before I brought it up, which usually means they have already decided it is worth something. What they objected to, strongly and unprompted, was a per-transaction cut. Two of them had left another platform over exactly that. The mental model is that the customer is theirs, the relationship is theirs, and a platform taking a percentage of a sale it did not create feels like rent rather than a service. A flat monthly number did not trigger any of that, even at a similar effective cost. The fourth thing is less a finding than an absence. Not one of them mentioned discovery. We have spent a lot of roadmap arguing about whether merchants should be findable by customers who don't already know them, and it is simply not a problem they have. Their customers know them. They came from a physical shop, or a neighbour, or a group. Search is our idea, not theirs. What I would take into the spec from this. Build the sendable artifact first, not the storefront. Make curation the default and completeness the option, which is the inverse of what we have designed so far. Charge monthly and never per transaction. And park discovery until somebody asks for it, which on this evidence may be never. Caveat worth stating plainly. Twelve merchants in two cities is not a sample, it is a set of anecdotes with a consistent shape. The pricing finding in particular deserves a proper test before we build a business model on it.
```
Distinct outputs across repeated identical runs:

```
1. Notes from the merchant interviews, twelve sessions over three weeks, all Chennai and Coimbatore, all running a business that already sells through some combination of Instagram, WhatsApp and walking into the shop. The headline is that none of them think of themselves as having an online store. They think of themselves as having customers who happen to message them. That distinction sounds like semantics and it isn't, because every piece of software we have shown them assumes the first framing. Catalogue, inventory, storefront, cart. Those words describe a shop that exists on the internet. What these merchants have is a conversation that occasionally becomes a sale. Second finding, and this one surprised me. Nine of the twelve had already built something that functions as a catalogue. Not in any tool we make. In a spreadsheet, or in a WhatsApp broadcast list, or in one case a Google Doc with photos pasted in that she sends as a PDF. They built it because customers kept asking the same question, which is what do you have, and answering that question forty times a day was eating their morning. So the demand is real and the workaround is universal. That is usually the strongest signal you get in this kind of research. The thing they built themselves tells you what the product should do far more reliably than what they say they want when you ask them directly. What the workarounds have in common is worth listing. They are all a single artifact that can be sent. Not browsed, sent. The merchant does not want the customer to explore, they want to answer a question and get back to the conversation. Every one of them is manually curated rather than complete, because the point is not to list the inventory, it is to show the six things worth showing this week. And all of them are casual about accuracy in a way that would horrify anybody who has built commerce software. Prices are out of date. Sold items are still in the list. Nobody minded, because the conversation corrects it. That last point is the one I keep coming back to. We have been designing for correctness. A catalogue that is wrong is a bug, so we built sync, and stock counts, and a publish flow that stops you shipping something incomplete. But the merchants are not optimising for correctness, they are optimising for speed of reply. A slightly wrong answer in ten seconds beats a perfect answer in ten minutes, because the customer is on the other end waiting and attention is the scarce thing, not accuracy. Third finding, on pricing. Nobody objected to a fee. Several of them asked what it would cost before I brought it up, which usually means they have already decided it is worth something. What they objected to, strongly and unprompted, was a per-transaction cut. Two of them had left another platform over exactly that. The mental model is that the customer is theirs, the relationship is theirs, and a platform taking a percentage of a sale it did not create feels like rent rather than a service. A flat monthly number did not trigger any of that, even at a similar effective cost. The fourth thing is less a finding than an absence. Not one of them mentioned discovery. We have spent a lot of roadmap arguing about whether merchants should be findable by customers who don't already know them, and it is simply not a problem they have. Their customers know them. They came from a physical shop, or a neighbour, or a group. Search is our idea, not theirs. What I would take into the spec from this. Build the sendable artifact first, not the storefront. Make curation the default and completeness the option, which is the inverse of what we have designed so far. Charge monthly and never per transaction. And park discovery until somebody asks for it, which on this evidence may be never. Caveat worth stating plainly. Twelve merchants in two cities is not a sample, it is a set of anecdotes with a consistent shape. The pricing finding in particular deserves a proper test before we build a business model on it.
```
```
2. Notes from the merchant interviews, twelve sessions over three weeks, all Chennai and Coimbatore, all running a business that already sells through some combination of Instagram, WhatsApp and walking into the shop. The headline is that none of them think of themselves as having an online store. They think of themselves as having customers who happen to message them. That distinction sounds like semantics and it isn't, because every piece of software we have shown them assumes the first framing. Catalogue, inventory, storefront, cart. Those words describe a shop that exists on the internet. What these merchants have is a conversation that occasionally becomes a sale. Second finding, and this one surprised me. Nine of the twelve had already built something that functions as a catalogue. Not in any tool we make. In a spreadsheet, or in a WhatsApp broadcast list, or in one case a Google Doc with photos pasted in that she sends as a PDF. They built it because customers kept asking the same question, which is what do you have, and answering that question forty times a day was eating their morning. So the demand is real and the workaround is universal. That is usually the strongest signal you get in this kind of research. The thing they built themselves tells you what the product should do far more reliably than what they say they want when you ask them directly. What the workarounds have in common is worth listing. They are all a single artifact that can be sent. Not browsed, sent. The merchant does not want the customer to explore, they want to answer a question and get back to the conversation. Every one of them is manually curated rather than complete, because the point is not to list the inventory, its to show the six things worth showing this week. And all of them are casual about accuracy in a way that would horrify anybody who has built commerce software. Prices are out of date. Sold items are still in the list. Nobody minded, because the conversation corrects it. That last point is the one I keep coming back to. We have been designing for correctness. A catalogue that is wrong is a bug, so we built sync, and stock counts, and a publish flow that stops you shipping something incomplete. But the merchants are not optimising for correctness, they are optimising for speed of reply. A slightly wrong answer in ten seconds beats a perfect answer in ten minutes, because the customer is on the other end waiting and attention is the scarce thing, not accuracy. Third finding, on pricing. Nobody objected to a fee. Several of them asked what it would cost before I brought it up, which usually means they have already decided it is worth something. What they objected to, strongly and unprompted, was a per-transaction cut. Two of them had left another platform over exactly that. The mental model is that the customer is theirs, the relationship is theirs, and a platform taking a percentage of a sale it did not create feels like rent rather than a service. A flat monthly number did not trigger any of that, even at a similar effective cost. The fourth thing is less a finding than an absence. Not one of them mentioned discovery. We have spent a lot of roadmap arguing about whether merchants should be findable by customers who dont already know them, and it is simply not a problem they have. Their customers know them. They came from a physical shop, or a neighbour, or a group. Search is our idea, not theirs. What I would take into the spec from this. Build the sendable artifact first, not the storefront. Make curation the default and completeness the option, which is the inverse of what we have designed so far. Charge monthly and never per transaction. And park discovery until somebody asks for it, which on this evidence may be never. Caveat worth stating plainly. Twelve merchants in two cities is not a sample, it is a set of anecdotes with a consistent shape. The pricing finding in particular deserves a proper test before we build a business model on it.
```
## typos-02  (typos) — 1 wrong fix(es)

```
IN   the onbaording flow is breaking for users who dont have a profile pic set. their seeing a blank circle instead of the initials fallback
REF  The onboarding flow is breaking for users who don't have a profile pic set. They're seeing a blank circle instead of the initials fallback
OUT  The onboarding flow is breaking for users who don't have a profile pic set. Their seeing a blank circle instead of the initials fallback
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
## sty-08  (stylistic) — 2 missed, UNSTABLE: 2 distinct outputs

```
IN   why are we building this? because three merchants asked for it in the same week and that has never happened before.
REF  Why are we building this? Because three merchants asked for it in the same week and that has never happened before.
OUT  why are we building this? because three merchants asked for it in the same week and that has never happened before.
```
Distinct outputs across repeated identical runs:

```
1. why are we building this? because three merchants asked for it in the same week and that has never happened before.
```
```
2. Why are we building this? Because three merchants asked for it in the same week and that has never happened before.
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
## fmt-05  (formatting) — 2 missed

```
IN   run `swift run nitpick-eval` from the evals dir. it reads fixtures/*.json and writes to results/<timestamp>/
REF  Run `swift run nitpick-eval` from the evals dir. It reads fixtures/*.json and writes to results/<timestamp>/
OUT  run `swift run nitpick-eval` from the evals dir. it reads fixtures/*.json and writes to results/<timestamp>/
```
## fmt-08  (formatting) — 2 missed

```
IN   see PRD.md section 3 for the architecture. the seven modules are listed there with there responsibilities
REF  See PRD.md section 3 for the architecture. The seven modules are listed there with their responsibilities
OUT  see PRD.md section 3 for the architecture. the seven modules are listed there with their responsibilities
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
## ww-06  (wrong-word) — 1 missed, 1 over-edit(s), UNSTABLE: 2 distinct outputs

```
IN   the eng manger has been quite about the timeline which is not a good sign
REF  The eng manager has been quiet about the timeline which is not a good sign
OUT  The eng manager has been quite about the timeline, which is not a good sign
```
Distinct outputs across repeated identical runs:

```
1. The eng manager has been quite about the timeline, which is not a good sign
```
```
2. The manager has been quite about the timeline, which is not a good sign
```
## typos-10  (typos) — 1 missed, UNSTABLE: 3 distinct outputs

```
IN   the metric we chose is effecting how the team prioritises. we optimised for signups and got a lot of accounts that never send a message
REF  The metric we chose is affecting how the team prioritises. We optimised for signups and got a lot of accounts that never send a message
OUT  The metric we chose is effecting how the team prioritises. We optimised for signups and got a lot of accounts that never send a message
```
Distinct outputs across repeated identical runs:

```
1. The metric we chose is effecting how the team prioritises. We optimised for signups and got a lot of accounts that never send a message
```
```
2. the metric we chose is affecting how the team prioritises. we optimised for signups and got a lot of accounts that never send a message
```
```
3. The metric we chose is affecting how the team prioritises. We optimised for signups and got a lot of accounts that never send a message
```
## ww-03  (wrong-word) — 1 missed, UNSTABLE: 3 distinct outputs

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
```
3. We should run a trail with 20 merchants before committing to the full rollout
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
## ww-05  (wrong-word) — 4 over-edit(s)

```
IN   merchants dont wnt a per transaction cut, two of them left another platform over exactly that
REF  Merchants don't want a per transaction cut, two of them left another platform over exactly that
OUT  Merchants don't want a per-transaction cut. Two of them left another platform over exactly that
```
## fmt-01  (formatting) — 1 over-edit(s)

```
IN   @arvind can you take a look at the badge states? the spec is at https://plane.so/bored-creative/BUILD-42 and i've left comments inline
REF  @arvind can you take a look at the badge states? The spec is at https://plane.so/bored-creative/BUILD-42 and I've left comments inline
OUT  @arvind, can you take a look at the badge states? The spec is at https://plane.so/bored-creative/BUILD-42 and I've left comments inline
```
## sty-05  (stylistic) — 1 over-edit(s)

```
IN   we tried it. it didnt work. we tried something else. that didnt work either. the third thing worked and we still dont fully know why
REF  We tried it. It didn't work. We tried something else. That didn't work either. The third thing worked and we still don't fully know why
OUT  We tried it. It didn't work. We tried something else. That didn't work either. The third thing worked, and we still don't fully know why
```
## clean-02  (clean) — UNSTABLE: 2 distinct outputs

```
IN   I've moved the verified accounts spec to next sprint. Design is still working through the badge states.
REF  I've moved the verified accounts spec to next sprint. Design is still working through the badge states.
OUT  I've moved the verified accounts spec to next sprint. Design is still working through the badge states.
```
Distinct outputs across repeated identical runs:

```
1. I've moved the verified accounts spec to next sprint. Design is still working through the badge states.
```
```
2. I've moved the verified accounts spec to the next sprint. Design is still working through the badge states.
```
## typos-13  (typos) — UNSTABLE: 2 distinct outputs

```
IN   wht is the eta on the catalogue import? merchants are asking and i dont have a answer for them
REF  What is the ETA on the catalogue import? Merchants are asking and I don't have an answer for them
OUT  What is the ETA on the catalogue import? Merchants are asking and I don't have an answer for them
```
Distinct outputs across repeated identical runs:

```
1. What is the ETA on the catalogue import? Merchants are asking and I don't have an answer for them
```
```
2. what is the eta on the catalogue import? merchants are asking and i dont have an answer for them
```
## fmt-09  (formatting) — UNSTABLE: 2 distinct outputs

```
IN   | metric | before | after |
|---|---|---|
| activation | 30% | 34% |
| d7 retention | 18% | 18% |
REF  | metric | before | after |
|---|---|---|
| activation | 30% | 34% |
| d7 retention | 18% | 18% |
OUT  | metric | before | after |
|---|---|---|
| activation | 30% | 34% |
| d7 retention | 18% | 18% |

```
Distinct outputs across repeated identical runs:

```
1. | metric | before | after |
|---|---|---|
| activation | 30% | 34% |
| d7 retention | 18% | 18% |

```
```
2. | metric | before | after | 
|---|---|---|
| activation | 30% | 34% |
| d7 retention | 18% | 18% |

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