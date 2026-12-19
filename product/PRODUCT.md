# Product plan

Working name: Trade Kill Switch. The public name is not chosen.

This is the rubric for agents and founders. If a request is not in this plan, ask before building it.

## The business we are building toward

A profitable software product that helps traders keep the personal limits they set, so they can pursue their larger trading goals.

The first sale is a hosted website. A trader links a brokerage account, sets rules, and arms a session. After a rule trips, the service cancels waiting orders and closes open positions, then tells the trader right away. The trader keeps using the broker's own app.

The product is planned for website, Android, and iOS. The website comes first.

## The problem

A trader can set a personal stop for the day: a limit on how much they are willing to lose, or another rule they meant to keep. After that limit is hit, they often keep trading anyway.

The broker's app will still take the next order. A stop on one trade only protects that one trade. Getting out of one position does not stop the next buy or sell. So the trader can keep going after the day's rule is already broken, and keep losing, until the account is badly damaged or blown.

This product exists to stop that. When the trader's own rule trips, the service cancels waiting orders and closes open positions. If the trader places another trade in the broker's app while the lockout is still on, that new trade is closed too. The trader can still open the broker's app. The protection is on the account, not on the app.

## Who it is for

The first users are the founders, then 2 or 3 other traders. Those other traders are not identified yet. Finding them is part of the work.

The first market is the United States. The first instruments are US stocks and options. Other countries are later.

## First product

The first product is the core loop, proved on a practice or mock account, then run on a small live account for the founders and 2 or 3 traders.

The loop:

1. A trader signs in.
2. The trader sets personal rules.
3. The trader arms the session. The rules freeze.
4. The service watches the account.
5. After a rule trips, waiting orders are cancelled and open positions are closed.
6. The trader is told right away that the service closed the account risk.
7. The trader can see what happened, including broker order ids.
8. A company admin can see those users and help when something goes wrong.

Practice comes first. Live money comes after the loop works, and after the live gates below.

## Rules for the first product

Use Trade Freedom as a reference for the rule ideas. Design the hosted rules for this product. Do not copy the local lockout tool as-is.

The five rule ideas:

- Daily loss
- Profit giveback after a profit target
- Position size
- Consecutive losing trades
- Count of losing trades

Position size means a cap on how much money is at stake in an open position, including stocks and options.

## What the first product must include as SaaS

- Sign up and sign in
- Customer account
- Company admin account
- The core loop
- A record of cancels and closes
- An immediate notice to the trader after a close
- Enough admin to manage the first users
- A website that works on a computer and a phone

Billing can be built in test mode during the practice phase. Charging real cards waits on legal review.

## Success

The first product worked when all three are true:

- The loop works.
- The founders and 2 or 3 traders use it on real trading days.
- Those traders say they would pay for it.

## What we may say

After the trader's own rule trips, the service cancels waiting orders and closes open positions, including trades placed later in the broker's app.

The trader is told right away when the service has closed the account risk.

The trader can still open the broker's app. A close can fill at a worse price than the number on the rule. Speed is best effort until it is measured.

## What we may not say

These stay forbidden. Closing positions and sending a notice do not make them true.

- The account is locked at the broker.
- A device or the broker's app is blocked or closed.
- Protection never has a gap.
- The loss stops at the dollar on the rule.
- A close happens in a published number of milliseconds, before that time is measured.

## Live gates

Before a live close:

- Practice or mock loop has worked.
- The broker's official third-party access is approved. For Webull, that path is Connect. Approval is not guaranteed.
- The trader has signed a limited trading authorization.
- A lawyer has reviewed the product before anyone is charged.

Do not collect a customer's personal broker API secret for the hosted product.

## Notices after a close

When the service closes a trader, it tells them immediately.

The notice should use the best channel that can reach them:

- Website, on the dashboard they already have open
- Email
- Android or iOS app notification, once those apps exist
- Cellular text, if the founders choose to offer it
- Desktop app notice, if a desktop app exists later

The first product sends the website notice and email. Other channels follow as those apps exist.

## Front ends

The product is planned for:

1. Website, first priority. It must work on a computer and a phone.
2. Android app
3. iOS app

Desktop apps may come later. They are not required for the first product.

## Later, not in the first product

- Extra brokers, after the first broker loop works
- Other countries, after the US product works
- Android and iOS apps, after the website loop works
- Cellular text and desktop apps
- Public signup at scale
- A large server fleet

Webull is the first broker. More platforms can follow. The website names a broker or a country only after it is supported.

## Prerequisites

- Two founders, deciding product questions together
- This product plan, accepted by both founders
- A practice or mock broker path for the first build
- Webull Connect application, started early because approval is not guaranteed
- A lawyer, before charging or treating live closes as a sold product
- 2 or 3 traders willing to try the live first product
- Company admin access for the founders

## Open decisions

- Public product name
- Application stack
- Price
- The 2 or 3 design-partner traders
- Whether a company admin may cancel a rule freeze, and under what consent and audit
- Exact behavior of each of the five rules
- Which brokers come after Webull
- Which countries come after the United States
- Whether the first product also sends a cellular text, or waits until email and the website notice work
- When Android and iOS start, after the website loop works
