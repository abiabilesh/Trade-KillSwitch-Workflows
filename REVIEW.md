# Review instructions

Failure in this product means a trader's limit is ignored, a secret is exposed, a live order is sent without a founder asking, or a customer is told a forbidden claim from `product/PRODUCT.md`. Those are always Important.

Review the change, not the whole repo. Find real defects, not style.

## What counts as a finding

Report a finding only when you can say:

- **Problem:** what the code does wrong, with a file and a line.
- **Impact:** what actually happens to a trader, an order, or data.
- **Evidence:** a realistic path that triggers it.
- **Fix:** a concrete change.

If you cannot show a realistic path, do not report it. If a bug is part of a pattern, say so, so every case gets fixed. If nothing holds up, write **No material issues found.**

## Order of importance

1. Security
2. Data integrity
3. Wrong business behavior
4. Race conditions and double actions
5. Breaking the API the website uses
6. Reliability
7. Performance
8. Maintainability

## Always check

- **Ownership:** a trader can only read or change their own sessions, rules, and history. Look for lookups by id with no owner filter.
- **Rule trips:** when a close, notice, or rule trip changes, waiting orders are cancelled, open positions are closed, and the trader is told.
- **Double actions:** a double click, retry, or two workers cannot arm twice, close twice, or send a second order.
- **Money:** prices, P&L, and limits use `Decimal`, never `float`. Check boundaries: zero, negative, exactly at the limit.
- **Transactions:** related writes commit together. No transaction is held open during a broker call or email send.
- **Outside calls:** every call has a timeout, failures are recorded, and nothing assumes success.
- **Migrations:** they work on existing rows, not just an empty database.
- **API contract:** field names, status codes, and error codes the website uses still match.
- **Secrets:** no password, code, token, or key in logs, responses, or commits.
- **Reuse:** new code that copies an existing helper or rule. Name both places.
- **Locked checks:** editing a locked check so current work can pass is Important.

## Skip

Formatting, import order, naming taste, lockfiles, generated code, and anything `scripts/check.sh` or ruff already checks. Style and naming are a Nit. Report five of those at most.

One review round is enough.
