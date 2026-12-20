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
8. Run `scripts/check.sh` and the verify skill
9. One fresh review against `REVIEW.md`
10. Check with a real user
11. Keep, change, or stop

Do not skip to a large build. Do not add a later feature to the first product without updating `product/PRODUCT.md`.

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

A slice is a small piece a trader or admin can actually use.

A prompt is not a lock. Commands that cannot be undone are blocked by deny rules and hooks. Checks that have to run are in `scripts/check.sh`.

## Teaching

The founders are learning product and engineering. Explain the next step in plain language. Define a term the first time it is used.

## Change

If the same correction happens twice, update `product/PRODUCT.md`, this file, or the matching workflow.
