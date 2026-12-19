---
name: verify
description: Check a Trade Kill Switch change by reading the plan and the files that changed. Use before calling documentation or workflow work done, and before a commit a founder asked for.
---

# Verify

This repository has no running app. Check the change the way a founder would:

1. Read `product/PRODUCT.md` and the files that changed.
2. Confirm the change still matches the plan, including the forbidden claims.
3. Run `scripts/check.sh` and show the output.
4. If a file the check depends on looks wrong, stop and tell a founder.
