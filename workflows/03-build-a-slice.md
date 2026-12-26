# Build a slice

Use this after a slice plan and its checks are accepted.

## Steps

1. Build only the accepted slice. No unrelated changes or refactors.
2. Before writing code, read the repo's code standards (the backend keeps them in `standards/`) and search for existing code to reuse. Extend it instead of writing a second version.
3. If the change spans more than one file, say the plan in a few lines first. Say up front if it adds a dependency, a database migration, or changes an API the website uses.
4. Keep the website for showing state and collecting choices. Rule decisions, cancels, and closes live on the server.
5. Use a founder’s Webull paper account unless a founder asked for live. A founder live check uses that founder’s own account. Other traders wait for Connect, or another approved broker path.
6. Do not edit the accepted checks, or any locked check from a finished slice, to make the work pass. If a check looks wrong, stop and tell a founder. Follow `07-lock-checks.md`.
7. Do not read secrets into the chat.
8. Do not commit, push, deploy, send a live order, or charge a card unless a founder asks.
9. If a check fails, fix the product and run the check again. After three failed loops, stop and tell a founder what is stuck.
10. When the slice looks finished, use `04-check-done.md`.

## Done when

- The check in `04-check-done.md` has passed, and the result was shown.
