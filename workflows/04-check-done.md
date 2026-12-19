# Check done

Use this before calling any slice finished.

## Steps

1. Run `scripts/check.sh`.
2. Follow the verify skill in `.claude/skills/verify/SKILL.md` or `.cursor/skills/verify/SKILL.md`.
3. Run the check named in the slice plan.
4. If code exists, run the project's lint, typecheck, tests, and build.
5. If the change is visible, open the page and confirm the behavior. A screenshot of the first paint is not enough.
6. Try one action that should fail.
7. Check the related page that shares the same state.
8. Check the empty or error state if the slice touches one.
9. Give a fresh review the diff and `REVIEW.md`. One round is enough. Fix the findings that hold up.
10. Show the actual command output, and a screenshot when the change is visible.
11. If a check fails, fix it and run the check again.

## Done when

- `scripts/check.sh` passed.
- The named check passed.
- The evidence was shown to a founder.
- The work still matches `product/PRODUCT.md`.
