# Lock checks

Use this after a founder accepts a slice as done, and on every later change to a finished slice.

## When checks lock

After a founder accepts the slice checks and the slice is called done, those checks lock.

When a founder asks to commit, commit the locked checks with that slice. The saved copy is the finish line.

## Later work

1. Run the locked checks of every finished slice, plus the current slice checks.
2. If a locked check fails, stop. Do not edit it.
3. If the old behavior broke, fix the product and run the same checks again.
4. If the locked check is wrong, or the product need changed, use `05-change-the-plan.md`. A founder reviews the new check before it replaces the old one.
5. After three failed fix loops, stop and tell a founder what is stuck.
6. Once a tests folder exists, deny edits to that folder during build and proof. Until then, stop and tell a founder.

## Tokens

Run the locked suite and show which checks failed. Read an old test file only when a failure names it. Add new checks for the new slice. Leave locked checks as they are.

## Done when

- Finished slices still have their locked checks.
- Later work passed those checks, or a founder accepted a replacement.
