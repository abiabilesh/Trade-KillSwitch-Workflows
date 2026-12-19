# Trade Kill Switch

This repository is the operating manual. Agents working in `Trade-KillSwitch-FE` or `Trade-KillSwitch-BE` must read this repo before any other work. Product decisions are not in application code yet, so read `product/PRODUCT.md` before planning or building.

The website comes first. Prove the loop on a practice or mock account before live money, because a live close moves a real position.

Work is done only when `scripts/check.sh` passes, the slice check has been run, and the evidence was shown.

Wait for a founder before a commit, push, deploy, live broker order, or charge. Those cannot be undone from this chat.

Do not read secrets, including `.env` files. A key in the chat cannot be taken back.

If the repository surprises you, tell a founder. That is how a missing line in the plan gets found.
