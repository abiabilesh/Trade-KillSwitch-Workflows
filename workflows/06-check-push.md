# Check and push

Use this when a founder asks to run the needed checks and push commits. The skill name is `check-push`.

A founder must ask before a commit or a push. Do not push unless they asked.

## Steps

1. Find every affected repo: `Trade-KillSwitch-Workflows`, `Trade-KillSwitch-FE`, and `Trade-KillSwitch-BE`.
2. In each affected repo, read `AGENTS.md` and the matching verify skill. Read `product/PRODUCT.md` from the workflow repo.
3. In each affected repo, run `scripts/check.sh` and follow the verify skill. Show the actual output.
4. If code exists, run that project's lint, typecheck, tests, and build.
5. Confirm the change still matches `product/PRODUCT.md`, including the forbidden claims.
6. Confirm no `.env` file or other secret is staged.
7. If a check fails, stop. Fix it only if the founder asked for that work. Do not push a failing repo.
8. After the checks pass, commit in each affected repo if the founder asked to commit or push.
9. Push each affected repo the founder asked to push. Do not force-push. Do not skip hooks.
10. Show `git status` after each commit and each push.

## Done when

- Each affected repo passed its checks.
- Each requested commit exists.
- Each requested push reached the remote.
- The evidence was shown to a founder.
