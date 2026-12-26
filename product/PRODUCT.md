# Product plan

Working name: Trade Kill Switch. The public name is not chosen.

This is the rubric for agents and founders. If a request is not in this plan, ask before building it.

## The business we are building toward

A profitable software product that helps traders keep the personal limits they set, so they can pursue their larger trading goals.

The first sale is a hosted website. A trader links a brokerage account, sets rules, and arms a session. After a rule trips, the service cancels waiting orders and closes open positions, then tells the trader right away. The trader keeps using the broker's own app.

After the trader arms the session, the service keeps watching in the background. The website does not need to stay open.

The product is planned for website, Android, and iOS. The website comes first.

## The problem

A trader can set a personal stop for the day: a limit on how much they are willing to lose, or another rule they meant to keep. After that limit is hit, they often keep trading anyway.

The broker's app will still take the next order. A stop on one trade only protects that one trade. Getting out of one position does not stop the next buy or sell. So the trader can keep going after the day's rule is already broken, and keep losing, until the account is badly damaged or blown.

This product exists to stop that. When the trader's own rule trips, the service cancels waiting orders and closes open positions. If the trader places another trade in the broker's app while the lockout is still on, that new trade is closed too. The trader can still open the broker's app. The protection is on the account, not on the app.

## Who it is for

The first users are the founders, then 2 or 3 other traders. Those other traders are not identified yet. Finding them is part of the work.

The first market is the United States. The first instruments are US stocks and options. Other countries, other stocks, and crypto are later.

## First product

The first product is the core loop. Prove it on a founder’s Webull paper account. If paper cannot show cancel and close, or paper is not available, use a small live Webull account that belongs to that founder. After those founder checks work, ask Webull for Connect. Other traders wait until Connect is approved. If Webull says no, both founders choose another broker or connection provider and update this plan.

The loop:

1. A trader signs up and verifies their email before they can sign in. The email holds a 6-digit code that lasts 1 hour and stops working after 5 wrong tries. The trader can ask for a new code, and only the newest code works.
2. The trader sets personal rules.
3. The trader arms the session. The rules freeze.
4. The service watches the account in the background. The website does not need to stay open.
5. After a rule trips, waiting orders are cancelled and open positions are closed.
6. The trader is told right away that the service closed the account risk. Email is used if the website is closed.
7. The trader can see what happened, including broker order ids.
8. A company admin can see those users and help when something goes wrong.

Paper trading comes first. A founder live close comes after the founder live gates below. Other traders wait until Connect, or another approved broker path, is in place.

## Broker access order

Use this order. Do not skip ahead. Start with a founder’s Webull paper account.

1. A founder’s Webull paper account. PaperTrade keys are personal. Keep them on that founder’s own computer. They cover that founder’s account only. Other traders cannot connect through them. This shows that a tripped rule cancels waiting orders, closes open positions, and tells the trader, using Webull’s practice trades.
2. If the paper account cannot show that cancel and close, or paper is not available, use a small live Webull account that belongs to that founder. Still personal keys, still on that founder’s computer. A founder must ask before any live order. Other traders stay off this path.
3. After those founder checks work, ask Webull about Connect and apply. Connect is the login other traders use: they sign in on Webull’s page and grant access. Personal keys cannot do that login. Webull asks for a company name and a redirect URL. Approval is not guaranteed.
4. If Webull says no, try other brokers or connection providers. Schwab and tastytrade are candidates, not commitments. Those platforms also review a hosted app before other traders can connect. Both founders choose the new first broker, then this plan is updated.

Do not form a company just to run the paper or founder live checks. Form it before charging people, or sooner if Webull asks for company papers during review.

Do not put a founder’s personal broker keys on the hosted product. Do not collect a customer’s personal broker API secret.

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
- Email verification with a 6-digit code before a trader can sign in, with a way to send a new code. The same email holds a link that sets a password and verifies the email, for when the code does not work
- Forgot password: one email with a 6-digit code and a link. The code lasts 15 minutes and stops after 5 wrong tries. The link lasts 1 hour, and wrong tries do not stop it. Using either one ends both. A reset signs the trader out on every device and emails them that the password changed. A reset also verifies a pending email, because the code or link proves the trader owns the inbox
- The limits under Sign-in protection
- Customer account
- Company admin account
- Multiple roles. One role may only cancel auto-close, and nothing else
- A record of any undo of protection, including an undo by a founder
- The core loop
- A record of cancels and closes
- An immediate notice to the trader after a close
- Enough admin to manage the first users
- A website that works on a computer and a phone

Billing can be built in test mode during the practice phase. Charging real cards waits on legal review.

## Sign-in protection

A stranger who knows only a trader's email must not get in, flood the inbox, or lock the trader out.

Limits on the account:

- At most 5 code emails an hour, counting sign-up, new codes, and forgot password together.
- 10 wrong passwords in 15 minutes pause sign-in for 15 minutes, and the trader is emailed. A password reset lifts the pause. Devices that are already signed in keep working.

What keeps those limits from being used against the trader:

- **Secret link.** Every sign-up and reset email also holds a long secret link that sets a new password and verifies the email. It lasts as long as the hourly email limit, so when no new email can be sent, the newest link still works.
- **Known devices.** A browser that signed in within the last 90 days has 10 tries of its own, so a stranger's wrong passwords do not pause it. A password reset forgets every browser except the one that did the reset.
- **Limit per visitor.** One internet address gets fewer tries on an account than the account allows: 5 wrong passwords in 15 minutes, 4 code guesses an hour, 3 sign-up code emails an hour, and 3 reset emails an hour. Across all accounts, one address gets 100 sign-ins in 15 minutes, 100 code guesses an hour, 30 sign-up code emails an hour, and 30 reset emails an hour. A known browser is not held to the sign-in limit per visitor.

An email that fails to send is saved and sent again with the same code and link, until it is no longer true.

Two-factor sign-in is decided but comes later. It must be in place before real customers join, because a stolen password could reach an account that closes real positions.

The website needs a `/reset-password` page that reads the secret after `#token=` in the link. It must send cookies with sign-in and reset requests, or no browser becomes known. For that, the website and the server must share one domain, such as `app.example.com` and `api.example.com`.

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

Before a founder live close on that founder’s own Webull account:

- The founder paper-account loop has been tried. If paper cannot show cancel and close, or paper is not available, a founder live check may go ahead.
- A founder has asked for the live order.
- The personal keys stay on that founder’s computer.

Before a live close for any other trader:

- The founder paper loop has worked, or the founder live loop has worked if paper could not prove cancel and close.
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

The website notice can reach a trader who still has the dashboard open. Email is required because the website may be closed while the service is watching.

## Front ends

The product is planned for:

1. Website, first priority. It must work on a computer and a phone.
2. Android app
3. iOS app

Desktop apps may come later. They are not required for the first product.

A small founder console may be used to try the backend loop. It is not the customer website.

## Who builds what

One founder owns the backend. The other founder owns the website. The backend decides rules, cancels, and closes. The website shows state and collects choices.

## Stack

The backend API is FastAPI.

The backend also uses Python 3.13, uv, SQLAlchemy, Alembic, and pytest. The website and the founder console call this same API.

Change the database schema with Alembic migrations, so tables and columns can be upgraded without rebuilding the data layer from scratch.

Send email through Resend, from a domain the company owns. Until that domain exists, the backend keeps email in memory instead of sending it. Tests never send real email.

The first local backend may store data in SQLite through SQLAlchemy, because this founder computer does not yet have Postgres. The hosted product should move that same data layer to Postgres. The website stack, host, and watcher process are still open.

Design the backend so a later broker, country, or instrument can be added without rewriting the core loop. Keep records of arms, trips, cancels, closes, and the trader's fills so later stats and the trade calendar can read them.

## Later, not in the first product

- Extra brokers, after the first broker loop works. A denied Connect review is different: then both founders may choose a new first broker before other traders go live.
- Other countries, after the US product works
- Other stocks, and crypto, after the first US stocks and options loop works
- Trade review, stats, and journal features like TradeZella, after the first loop works
- A trade calendar, after the first loop works. Map the trader's trades to each date. Show that day's result, win rate, trade count, and the trades for that day. Use TradeZella's calendar as a reference. Design this for this product. Do not copy TradeZella as-is.
- Android and iOS apps, after the website loop works
- Cellular text and desktop apps
- Public signup at scale
- Support for a very large user count
- Extra servers, a job cluster, and recovery after a server or internet outage

Webull is the first broker. More platforms can follow. The website names a broker, a country, or an instrument only after it is supported.

The later product should be able to keep watching if a server restarts, and it should record a failed broker call if the internet or the broker is down. Do not claim that protection never has a gap. A job cluster is later work, when one watcher is no longer enough.

## Prerequisites

- Two founders, deciding product questions together
- This product plan, accepted by both founders
- A founder Webull paper account, with personal keys kept on that founder’s computer
- A small live Webull account that belongs to a founder, if paper cannot show cancel and close, or paper is not available
- After those founder checks, a Webull Connect request. Approval is not guaranteed
- A lawyer, before charging or treating live closes as a sold product
- 2 or 3 traders willing to try the live first product
- Company admin access for the founders

## Open decisions

- Public product name
- Which domain sends email, chosen with the public name
- Website stack, host, and watcher process. The host must pass on each visitor's real internet address, or the limit per visitor stays off or counts all visitors as one
- Price
- The 2 or 3 design-partner traders
- Trader consent before the cancel-auto-close role undoes protection
- Exact list of roles beyond the cancel-auto-close role
- Whether Google and Apple sign-in wait until after the core loop
- Whether admin sign-in needs a second factor before outside traders
- Which second factor traders use: a code from an app, a passkey, or both
- Whether phone-text sign-in stays out of the first product
- Exact behavior of each of the five rules
- Which brokers come after Webull
- Which countries come after the United States
- Whether the first product also sends a cellular text, or waits until email and the website notice work
- When Android and iOS start, after the website loop works
- Exact stats on the later trade calendar, and whether a day opens to each trade on that date
