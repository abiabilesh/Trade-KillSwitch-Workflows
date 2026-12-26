# How we work

Two founders build this product. Agents help plan, write, test, and explain. The founders decide.

This file is the working agreement. The step-by-step software workflows live in `workflows/`.

## Prerequisite

Work in `Trade-KillSwitch-FE` or `Trade-KillSwitch-BE` starts only after this workflow repo is present and read. If it is missing, the agent stops.

## Process

Follow this order:

1. Problem and customer
2. First product
3. Requirements written in `product/PRODUCT.md`
4. Prerequisites
5. Plan the next slice
6. Write the check that proves the slice, and wait for a founder to accept it
7. Build
8. Run `scripts/check.sh`, the locked checks of finished slices, and the verify skill
9. One fresh agent review against `REVIEW.md`, posted on the pull request. It is required before a merge. A CodeRabbit review is optional (`workflows/06-check-push.md`)
10. Check with a real user
11. Keep, change, or stop

Do not skip to a large build. Do not add a later feature to the first product without updating `product/PRODUCT.md`.

A slice is a small piece a trader or admin can actually use, from the screen to the server. Write the minimum spec, cut it, ship it, then iterate with a user. Users are experts in the pain. They are not the spec writers. Record what they last did, what they already tried, and what failed.

## Locked checks

After a founder accepts a slice as done, its checks lock. Later work must still pass those checks. If a locked check fails, fix the product. Do not edit the check so the current work can pass. Follow `workflows/07-lock-checks.md`.

Change a locked check only after a founder reviews the replacement, or after the founders change `product/PRODUCT.md`.

## Decisions

The founders decide together. If they disagree, write both options in `product/PRODUCT.md` under open decisions, then choose one before building.

Agents do not invent a customer promise, a price, a live broker action, or a charge.

A merge, deploy, live order, or charge stays with a founder.

## Software workflow

Use the matching file in `workflows/`:

- Gather or change a requirement: `workflows/01-gather-requirements.md`
- Plan the next slice: `workflows/02-plan-a-slice.md`
- Build the slice: `workflows/03-build-a-slice.md`
- Check that it is done: `workflows/04-check-done.md`
- Change the plan: `workflows/05-change-the-plan.md`
- Check and push: `workflows/06-check-push.md`
- Lock checks and keep them passing: `workflows/07-lock-checks.md`
- Record a design change from a conversation: `workflows/08-record-design-change.md`

A prompt is not a lock. Commands that cannot be undone are blocked by deny rules and hooks. Checks that have to run are in `scripts/check.sh`.

## Tokens

Keep always-on files short. Read `product/PRODUCT.md` and the one workflow this step needs. Let the agent search the rest.

One slice per chat. Start a new chat when the slice is done, the agent is looping, or the task changed. Do not paste full transcripts, full docs, or previous chats.

Show check output, a screenshot, or a command log. Do not rewrite a long narrative of the work.

Add a rule only after the same mistake happens twice.

## Teaching

The founders are learning product and engineering. Explain the next step in plain language. Define a term the first time it is used.

## Change

If the same correction happens twice, update `product/PRODUCT.md`, this file, or the matching workflow.
