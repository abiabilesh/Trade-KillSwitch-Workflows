# Trade Kill Switch

This repository is the operating manual. Agents working in `Trade-KillSwitch-FE` or `Trade-KillSwitch-BE` must read this repo before any other work. Product decisions are not in application code yet, so read `product/PRODUCT.md` before planning or building.

The website comes first. After a trader arms a session, the service keeps watching even if the website is closed. The backend API is FastAPI. The website and any founder console use that same API. Prove the loop on a founder’s Webull paper account. If paper cannot show cancel and close, use a small live account that belongs to that founder. Ask Webull for Connect only after those founder checks work. Other traders wait for Connect. If Webull says no, both founders choose another broker. A live close moves a real position.

Work is done only when `scripts/check.sh` passes, the slice check has been run, locked checks of finished slices still pass, and the evidence was shown.

If a locked check fails, fix the product. Do not edit the check so the current work can pass.

Wait for a founder before a commit, push, deploy, live broker order, or charge. Those cannot be undone from this chat.

Every pull request in all three repos needs a fresh agent review posted on it before it merges. Follow step 13 of `workflows/06-check-push.md`.

Do not read secrets, including `.env` files. A key in the chat cannot be taken back.

Read `product/PRODUCT.md` and the one workflow this step needs. Do not paste full transcripts or previous chats.

If a conversation changes the design, follow `workflows/08-record-design-change.md`. Ask a founder to review the draft before editing `product/PRODUCT.md`.

If the repository surprises you, tell a founder. That is how a missing line in the plan gets found.
