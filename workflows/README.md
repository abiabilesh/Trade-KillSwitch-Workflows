# Software workflows

These are the repeatable steps for building the product. Read the matching file before starting that kind of work.

| File | Use when |
| --- | --- |
| [01-gather-requirements.md](01-gather-requirements.md) | A need is unclear, or a founder asks for something new |
| [02-plan-a-slice.md](02-plan-a-slice.md) | The next piece of work is ready to plan |
| [03-build-a-slice.md](03-build-a-slice.md) | A plan is accepted and coding can start |
| [04-check-done.md](04-check-done.md) | Work looks finished and must be proved |
| [05-change-the-plan.md](05-change-the-plan.md) | A founder wants to change `product/PRODUCT.md` or a locked check |
| [06-check-push.md](06-check-push.md) | A founder asks to run the needed checks and push commits |
| [07-lock-checks.md](07-lock-checks.md) | A slice is done, or later work must keep old checks passing |
| [08-record-design-change.md](08-record-design-change.md) | A conversation changes the design and the plan may need an update |

Write down what the agent cannot see. Give the work a check that can fail. After a slice is done, lock that check. Put irreversible actions behind a deny rule, a hook, or a founder.
