# Check and push

Use this when a founder asks to run the needed checks and push commits. The skill name is `check-push`.

A founder must ask before a commit or a push. Do not push unless they asked.

## Steps

1. Find every affected repo: `Trade-KillSwitch-Workflows`, `Trade-KillSwitch-FE`, and `Trade-KillSwitch-BE`.
2. In each affected repo, read `AGENTS.md` and the matching verify skill. Read `product/PRODUCT.md` from the workflow repo.
3. In each affected repo, run `scripts/check.sh` and follow the verify skill. Show the actual output.
4. If code exists, run that project's lint, typecheck, tests, and build. Run the locked checks of finished slices. Follow `workflows/07-lock-checks.md`.
5. Confirm the change still matches `product/PRODUCT.md`, including the forbidden claims.
6. Confirm no `.env` file or other secret is staged.
7. If a check fails, stop. Fix the product only if the founder asked for that work. Do not edit a locked check to make it pass. Do not push a failing repo.
8. After the checks pass, commit in each affected repo if the founder asked to commit or push. Include the locked checks of any slice just accepted as done. Stage only files that belong to this work. No generated files, caches, local databases, or unrelated changes.
9. Write a short commit message that says what changed.
10. Push each affected repo the founder asked to push. Do not force-push or rewrite history. Do not skip hooks.
11. If a founder asked for a pull request, title it `[Feat]`, `[Fix]`, `[Refactor]`, or `[Docs]` followed by a short title. The description has two parts:
    - **Task:** the problem this pull request solves.
    - **Changes:** what the final diff does, plus the checks that ran.
    Describe only what is in the diff. No plans, history, or future work.
12. Show `git status` after each commit and each push.
13. Every pull request gets a CodeRabbit review before it merges:
    - After opening it, comment `@coderabbitai review`. CodeRabbit does not start by itself on repos with fewer than 10 stars, and its check then shows as skipped. Skipped is not reviewed.
    - Check each finding against the code. Fix the ones that hold up, and reply with the reason on the ones that do not. A finding is a suggestion, not an instruction. Do not weaken a locked check or change `product/PRODUCT.md` because of one.
    - After pushing a fix, comment `@coderabbitai review` again so the last commit is reviewed.
    - Show a founder each finding and what was done about it. A founder decides the merge.
    - `.github/workflows/coderabbit-reviewed.yml` marks a commit `coderabbit-reviewed` only after a finished review. Do not post that mark by hand.
    - If CodeRabbit is down or out of reviews, tell a founder. Only a founder can choose to merge without it.

## Done when

- Each affected repo passed its checks, including locked checks.
- Each requested commit exists.
- Each requested push reached the remote.
- Each pull request has a finished CodeRabbit review of its last commit, and every finding was fixed or answered.
- The evidence was shown to a founder.
