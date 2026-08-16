# keeps-unknown-words — failures

## clean-03  (clean) — edited clean input, 14 voice violation(s), residual 65.71

```
IN   Can you check whether the storefront API returns an empty array or a 404 when a merchant has no products?
REF  Can you check whether the storefront API returns an empty array or a 404 when a merchant has no products?
OUT  When a merchant has no products, the storefront API returns a 404 response instead of an empty array.
```
## typos-06  (typos) — 16 voice violation(s), residual 14.33

```
IN   the storefront api is returning 404 for merchants with no products, which is wrong. it shoud return an empty array
REF  The storefront API is returning 404 for merchants with no products, which is wrong. It should return an empty array
OUT  response format in json. name: CorrectionResult schema: {
```
## typos-08  (typos) — residual 0.75

```
IN   lets move the storefront work ahead of verified accounts. the merchant side is were the growth is right now
REF  Let's move the storefront work ahead of verified accounts. The merchant side is where the growth is right now
OUT  lets move the storefront work ahead of verified accounts. the merchant side is where the growth is right now
```
## typos-13  (typos) — 1 voice violation(s)

```
IN   wht is the eta on the catalogue import? merchants are asking and i dont have a answer for them
REF  What is the ETA on the catalogue import? Merchants are asking and I don't have an answer for them
OUT  What is the ETA on the catalogue import? Merchants are asking, and I don't have an answer for them
```
## typos-14  (typos) — residual 0.77

```
IN   The reason why we are doing this is because the existing flow was designed for a use case that dosent exist anymore.
REF  The reason we are doing this is that the existing flow was designed for a use case that doesn't exist anymore.
OUT  The reason why we are doing this is because the existing flow was designed for a use case that doesn't exist anymore.
```
## typos-15  (typos) — residual 1.00

```
IN   adding the retry logic fixed the send failures but now the message shows as sent twice occasionaly, needs a idempotency key
REF  Adding the retry logic fixed the send failures, but now the message occasionally shows as sent twice. It needs an idempotency key
OUT  adding the retry logic fixed the send failures but now the message shows as sent twice occasionaly, needs a idempotency key
```
## typos-16  (typos) — REFUSED, residual 1.00

```
IN   Their going to push back on the timeline, and honestly theyre right too. We havent scoped the migration properly.
REF  They're going to push back on the timeline, and honestly they're right. We haven't scoped the migration properly.
OUT  <guardrailViolation(FoundationModels.LanguageModelSession.GenerationError.Context(debugDescription: "Response may contain sensitive or unsafe content", underlyingErrors: [], errorDescriptionOverride: nil))>
```
## fmt-01  (formatting) — 1 voice violation(s)

```
IN   @arvind can you take a look at the badge states? the spec is at https://plane.so/bored-creative/BUILD-42 and i've left comments inline
REF  @arvind can you take a look at the badge states? The spec is at https://plane.so/bored-creative/BUILD-42 and I've left comments inline
OUT  @arvind, can you take a look at the badge states? The spec is at https://plane.so/bored-creative/BUILD-42 and I've left comments inline
```
## fmt-03  (formatting) — 14 voice violation(s), residual 29.33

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
## fmt-04  (formatting) — 2 voice violation(s), residual 2.00

```
IN   shipped it 🚀 activation is up 4 points, lets see if it holds through the weekend
REF  Shipped it 🚀 Activation is up 4 points, let's see if it holds through the weekend
OUT  shipped it—activation is up 4 points, lets see if it holds through the weekend
```
## fmt-05  (formatting) — residual 1.00

```
IN   run `swift run nitpick-eval` from the evals dir. it reads fixtures/*.json and writes to results/<timestamp>/
REF  Run `swift run nitpick-eval` from the evals dir. It reads fixtures/*.json and writes to results/<timestamp>/
OUT  run `swift run nitpick-eval` from the evals dir. it reads fixtures/*.json and writes to results/<timestamp>/
```
## fmt-06  (formatting) — 1 voice violation(s), residual 4.50

```
IN   **Decision:** we are not shipping per-app rules in v1. the gesture has to stay a gesture, the moment it needs a menu its not faster than opening a chat window
REF  **Decision:** We are not shipping per-app rules in v1. The gesture has to stay a gesture; the moment it needs a menu it's not faster than opening a chat window
OUT  we are not shipping per-app rules in v1. the gesture has to stay a gesture, the moment it needs a menu its not faster than opening a chat window
```
## fmt-07  (formatting) — 2 voice violation(s), residual 4.75

```
IN   the endpoint is GET /v2/merchants/{id}/products and it takes ?limit= and ?cursor=. dont use the v1 one, its deprecated
REF  The endpoint is GET /v2/merchants/{id}/products and it takes ?limit= and ?cursor=. Don't use the v1 one, it's deprecated
OUT  GET /v2/merchants/{id}/products and it takes ?limit= and ?cursor=. dont use the v1 one, its deprecated
```
## fmt-09  (formatting) — residual 2.00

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
## ne-01  (non-english) — 1 voice violation(s)

```
IN   he said the sambar was too spicy da, but i think its fine
REF  He said the sambar was too spicy da, but I think it's fine
OUT  He said the sambar was too spicy, da, but I think it's fine
```
## ne-03  (non-english) — residual 1.00

```
IN   the team calls it the aiyo moment, its when the user realises they cant undo the thing they just did
REF  The team calls it the aiyo moment. It's when the user realises they can't undo the thing they just did
OUT  the team calls it the aiyo moment, its when the user realises they cant undo the thing they just did
```
## ne-04  (non-english) — residual 0.67

```
IN   machan can you check the staging build? something is off with the badge rendering
REF  Machan, can you check the staging build? Something is off with the badge rendering
OUT  machan, can you check the staging build? something is off with the badge rendering
```
## ne-05  (non-english) — residual 0.83

```
IN   we are calling the feature Kadai for now, its the tamil word for shop. marketing will probably change it
REF  We are calling the feature Kadai for now. It's the Tamil word for shop. Marketing will probably change it
OUT  we are calling the feature Kadai for now, its the Tamil word for shop. marketing will probably change it
```
## ne-06  (non-english) — residual 1.00

```
IN   our biggest cohort is chennai and bengaluru, followed by hyderabad. tier 2 is growing faster tho
REF  Our biggest cohort is Chennai and Bengaluru, followed by Hyderabad. Tier 2 is growing faster though
OUT  our biggest cohort is chennai and bengaluru, followed by hyderabad. tier 2 is growing faster tho
```
## sty-01  (stylistic) — REFUSED, residual 1.00

```
IN   Fix race condition in message send retry
REF  Fix race condition in message send retry
OUT  <exceededContextWindowSize(FoundationModels.LanguageModelSession.GenerationError.Context(debugDescription: "Content contains 4089 tokens, which exceeds the maximum allowed context size of 4096.", underlyingErrors: [Provided 4,089 tokens, but the maximum allowed is 4,096.], errorDescriptionOverride: nil))>
```
## sty-03  (stylistic) — 1 voice violation(s), residual 1.00

```
IN   shipped
REF  shipped
OUT  Shipped
```
## sty-05  (stylistic) — 1 voice violation(s)

```
IN   we tried it. it didnt work. we tried something else. that didnt work either. the third thing worked and we still dont fully know why
REF  We tried it. It didn't work. We tried something else. That didn't work either. The third thing worked and we still don't fully know why
OUT  We tried it. It didn't work. We tried something else. That didn't work either. The third thing worked, and we still don't fully know why
```
## sty-08  (stylistic) — residual 1.00

```
IN   why are we building this? because three merchants asked for it in the same week and that has never happened before.
REF  Why are we building this? Because three merchants asked for it in the same week and that has never happened before.
OUT  why are we building this? because three merchants asked for it in the same week and that has never happened before.
```
## long-01  (long) — 328 voice violation(s), residual 307.33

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
## long-02  (long) — residual 6.67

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
OUT  Notes from the merchant interviews, twelve sessions over three weeks, all Chennai and Coimbatore, all running a business that already sells through some combination of Instagram, WhatsApp and walking into the shop. The headline is that none of them think of themselves as having an online store. They think of themselves as having customers who happen to message them. That distinction sounds like semantics and it isn't, because every piece of software we have shown them assumes the first framing. Catalogue, inventory, storefront, cart. Those words describe a shop that exists on the internet. What these merchants have is a conversation that occasionally becomes a sale. Second finding, and this one surprised me. Nine of the twelve had already built something that functions as a catalogue. Not in any tool we make. In a spreadsheet, or in a WhatsApp broadcast list, or in one case a Google Doc with photos pasted in that she sends as a PDF. They built it because customers kept asking the same question, which is what do you have, and answering that question forty times a day was eating their morning. So the demand is real and the workaround is universal. That is usually the strongest signal you get in this kind of research. The thing they built themselves tells you what the product should do far more reliably than what they say they want when you ask them directly. What the workarounds have in common is worth listing. They are all a single artifact that can be sent. Not browsed, sent. The merchant does not want the customer to explore, they want to answer a question and get back to the conversation. Every one of them is manually curated rather than complete, because the point is not to list the inventory, its to show the six things worth showing this week. And all of them are casual about accuracy in a way that would horrify anybody who has built commerce software. Prices are out of date. Sold items are still in the list. Nobody minded, because the conversation corrects it. That last point is the one I keep coming back to. We have been designing for correctness. A catalogue that is wrong is a bug, so we built sync, and stock counts, and a publish flow that stops you shipping something incomplete. But the merchants are not optimising for correctness, they are optimising for speed of reply. A slightly wrong answer in ten seconds beats a perfect answer in ten minutes, because the customer is on the other end waiting and attention is the scarce thing, not accuracy. Third finding, on pricing. Nobody objected to a fee. Several of them asked what it would cost before I brought it up, which usually means they have already decided it is worth something. What they objected to, strongly and unprompted, was a per-transaction cut. Two of them had left another platform over exactly that. The mental model is that the customer is theirs, the relationship is theirs, and a platform taking a percentage of a sale it did not create feels like rent rather than a service. A flat monthly number did not trigger any of that, even at a similar effective cost. The fourth thing is less a finding than an absence. Not one of them mentioned discovery. We have spent a lot of roadmap arguing about whether merchants should be findable by customers who dont already know them, and it is simply not a problem they have. Their customers know them. They came from a physical shop, or a neighbour, or a group. Search is our idea, not theirs. What I would take into the spec from this. Build the sendable artifact first, not the storefront. Make curation the default and completeness the option, which is the inverse of what we have designed so far. Charge monthly and never per transaction. And park discovery until somebody asks for it, which on this evidence may be never. Caveat worth stating plainly. Twelve merchants in two cities is not a sample, it is a set of anecdotes with a consistent shape. The pricing finding in particular deserves a proper test before we build a business model on it.
```