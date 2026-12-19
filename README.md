# Trade Kill Switch workflows

This repository is the operating manual for building the product.

## Read in this order

1. [product/PRODUCT.md](product/PRODUCT.md) — what we are building
2. [process/HOW-WE-WORK.md](process/HOW-WE-WORK.md) — how the founders and agents work
3. [workflows/README.md](workflows/README.md) — the software workflows
4. [process/FOUNDER-SETUP.md](process/FOUNDER-SETUP.md) — the commands a founder runs on their own machine

## Layout

| Path | Purpose |
| --- | --- |
| `product/` | Product plan |
| `process/` | Working agreement and founder setup |
| `workflows/` | Step-by-step software workflows |
| `AGENTS.md` | Short instructions every agent loads |
| `CLAUDE.md` | Points Claude Code at `AGENTS.md` |
| `REVIEW.md` | What a fresh review treats as failure |
| `scripts/check.sh` | Checks that have to pass |
| `.claude/` | Claude Code deny rules, skills, and Stop hook |
| `.cursor/` | Cursor rules, skills, and hooks |
| `.github/` | CI and code owners |

## Prerequisite for the website and server repos

Keep this repo next to `Trade-KillSwitch-FE` and `Trade-KillSwitch-BE`. Agents in those two repos load this repo at session start. If this repo is missing, their hooks block tool use and `scripts/check.sh` fails.

The GitHub repo is `abiabilesh/Trade-KillSwitch-Workflows`. On this computer the files currently live one folder deeper, at `Trade-KillSwitch-Workflows/Trade-KillSwitch-Workflows`. The FE and BE scripts accept either layout, or `TKS_WORKFLOWS`.

## Open this repo as the workspace

Cursor and Claude Code load instructions from the folder that is open. Open this repository root when planning. Open `Trade-KillSwitch-FE` or `Trade-KillSwitch-BE` when building that app. Each of those repos carries the same deny rules and checks, and each one requires this workflow repo.

Older research notes stay outside this repo:

- `~/Drive/projects/backup/stealth-project/stealth-project/`
- `~/Drive/projects/backup/trade_freedom/`

Those notes are reference. `product/PRODUCT.md` is the rubric for this build.
