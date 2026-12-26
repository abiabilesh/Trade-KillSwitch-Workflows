# Check done

Use this before calling any slice finished.

## Steps

1. Run `scripts/check.sh`.
2. Follow the verify skill in `.claude/skills/verify/SKILL.md` or `.cursor/skills/verify/SKILL.md`.
3. Run the locked checks of every finished slice. Follow `07-lock-checks.md`.
4. Run the check named in the slice plan.
5. If code exists, run the project's lint, typecheck, tests, and build. In the backend that is `uv run ruff check app alembic` and `uv run pytest`.
6. If the change is visible, open the page and confirm the behavior. A screenshot of the first paint is not enough.
7. Try one action that should fail.
8. Check the related page that shares the same state.
9. Check the empty or error state if the slice touches one.
10. Give a fresh review the diff and `REVIEW.md`. One round is enough. Fix the findings that hold up.
11. Read the diff for changes nobody asked for, and remove them.
12. Show the actual command output, and a screenshot when the change is visible. Then report: what changed, which files, which checks ran and their results, and any assumption or risk still open.
13. If a check fails, fix the product and run the check again. After three failed loops, stop and tell a founder what is stuck. Do not edit a locked check to make it pass.

## Done when

- `scripts/check.sh` passed.
- The locked checks of finished slices passed.
- The named check passed.
- The evidence was shown to a founder.
- The work still matches `product/PRODUCT.md`.
- After a founder accepts the slice, its checks lock.
