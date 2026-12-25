#!/bin/bash
# Fast checks that have to pass before this repository is called done.
set -euo pipefail
cd "$(dirname "$0")/.."

fail=0
need() {
  if [ ! -e "$1" ]; then
    echo "missing $1" >&2
    fail=1
  fi
}

need AGENTS.md
need CLAUDE.md
need REVIEW.md
need product/PRODUCT.md
need process/HOW-WE-WORK.md
need workflows/README.md
need workflows/02-plan-a-slice.md
need workflows/04-check-done.md
need workflows/06-check-push.md
need workflows/07-lock-checks.md
need workflows/08-record-design-change.md
need .cursor/skills/check-push/SKILL.md
need .claude/skills/check-push/SKILL.md
need .cursor/skills/lock-checks/SKILL.md
need .claude/skills/lock-checks/SKILL.md
need .cursor/skills/record-design-change/SKILL.md
need .claude/skills/record-design-change/SKILL.md
need scripts/check.sh
need .claude/settings.json
need .claude/hooks/on-stop.sh
need .cursor/hooks.json
need .github/workflows/check.yml

if [ -f .claude/settings.json ]; then
  python3 -c 'import json,sys; json.load(open(".claude/settings.json"))' || fail=1
fi
if [ -f .cursor/hooks.json ]; then
  python3 -c 'import json,sys; json.load(open(".cursor/hooks.json"))' || fail=1
fi

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  if git ls-files | grep -E '(^|/)\.env(\.|$)' >/dev/null; then
    echo "a .env file is tracked by git" >&2
    fail=1
  fi
fi

if [ "$fail" -ne 0 ]; then
  echo "scripts/check.sh failed" >&2
  exit 1
fi

echo "scripts/check.sh passed"
