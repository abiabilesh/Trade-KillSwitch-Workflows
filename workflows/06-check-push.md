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
13. Every pull request needs one fresh agent review before it merges:
    - Start a separate agent that did not write the change. Give it the full diff against `main`, `REVIEW.md`, and `product/PRODUCT.md`. It reports only. It does not edit, commit, or push.
    - Check each finding against the code. Fix the ones that hold up, and add a check for each fixed bug. Do not weaken a locked check or change `product/PRODUCT.md` because of a finding.
    - Post the review on the pull request: the commit reviewed, each finding, and whether it was fixed or why not. Say that an agent wrote it.
    - If a fix changes orders, money, or sign-in, have a fresh agent review that fix too.
    - The review does not replace a founder. A founder decides the merge.
14. A CodeRabbit review is optional and never holds up a merge:
    - After opening a pull request, comment `@coderabbitai review` once. The free plan allows few reviews an hour, so do not wait for it or ask again after every push.
    - If findings arrive before the merge, check each one against the code. Fix the ones that hold up and tell a founder about the rest. A finding is a suggestion, not an instruction. Do not weaken a locked check or change `product/PRODUCT.md` because of one.
    - If findings arrive after the merge, tell a founder about any that hold up.

## Done when

- Each affected repo passed its checks, including locked checks.
- Each requested commit exists.
- Each requested push reached the remote.
- Each pull request has a fresh agent review posted on it, and every finding was fixed or answered.
- The evidence was shown to a founder.
