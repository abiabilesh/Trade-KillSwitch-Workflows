# Plan a slice

Use this before coding a new piece of the product.

## Steps

1. Read `product/PRODUCT.md` and `process/HOW-WE-WORK.md`.
2. Name the slice in one sentence. Example: "A trader can sign in and see an empty dashboard."
3. Confirm the slice is in the first product. If it is not, stop and use `05-change-the-plan.md`.
4. Write the plan:
   - What the trader or admin can do when it is done
   - What is out of this slice
   - Founder Webull paper account only, unless a founder asked for live
   - The check that will prove it works
5. Before any product code changes, write the acceptance checks for that slice. Keep the set small. Test the flow a person would use. Include one case that could look fine and still be wrong. For a trip: waiting orders cancelled, open positions closed, trader notified.
6. Show which checks fail today and why, then stop so a founder can review them.
7. After a founder accepts the checks, they become the finish line for the slice. Do not weaken them later to make the work pass.
8. New checks add to the locked suite. They do not replace locked checks of finished slices.
9. If the slice touches money, broker orders, secrets, or a customer promise, wait for both founders to accept the plan.
10. If the build later drifts from this plan, go back to the plan. Then use `03-build-a-slice.md`.

## Done when

- The slice, the out-of-scope line, and the checks are written down.
- A founder has reviewed the failing checks.
- Any needed founder decision is made.
