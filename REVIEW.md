# Review instructions

Failure in this product means a trader's limit is ignored, a secret is exposed, a live order is sent without a founder asking, or a customer is told a forbidden claim from `product/PRODUCT.md`. Those are always Important.

- A claim about behavior needs a file and a line as evidence.
- If a bug is part of a pattern, say so, so every case gets fixed.
- When a close, notice, or rule trip changes, check that waiting orders are cancelled, open positions are closed, and the trader is told.
- Editing a locked check so current work can pass is Important.
- Skip lockfiles, generated code, and anything `scripts/check.sh` already checks.
- Style and naming are a Nit. Report five of those at most.
- One review round is enough.
