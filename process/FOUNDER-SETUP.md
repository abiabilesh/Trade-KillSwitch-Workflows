# Founder setup

These steps belong to a founder. They live on your machine or on GitHub, so an agent should not apply them for you.

A small setup you understand is better than a complete one.

## On this computer

1. Clone `Trade-KillSwitch-Workflows` next to `Trade-KillSwitch-FE` and `Trade-KillSwitch-BE`. If the folder layout is different, set `TKS_WORKFLOWS` to the workflow repo root.
2. Open the repository root before starting Claude Code or Cursor. Agents in FE or BE will not run tools until the workflow repo is readable.
3. If FE or BE CI cannot read the private workflow repo, add a `WORKFLOWS_READ_TOKEN` secret that can read `abiabilesh/Trade-KillSwitch-Workflows`.
4. In Claude Code, run `/permissions` and remove old "don't ask again" allow rules you no longer need. A leftover allow can skip the safety check.
5. Run `/auto-mode-setup`, then read the draft before you accept it. Keep `"$defaults"` in the lists.
6. Add sandbox settings to `~/.claude/settings.json` after tests can run with fake values:

```json
{
  "sandbox": {
    "enabled": true,
    "autoAllowBashIfSandboxed": false,
    "allowUnsandboxedCommands": false,
    "failIfUnavailable": true
  },
  "permissions": {
    "deny": [
      "Read(~/.ssh/**)",
      "Read(~/.aws/**)"
    ]
  }
}
```

7. If Claude Code is using a local gateway, keep auto mode available. `CLAUDE_CODE_AUTO_MODE_SERVER=0` turns that checker off.

## On GitHub

Do this after the files are committed and pushed:

1. Require a pull request on the default branch.
2. Require the CI job named `check`.
3. Put both founders' GitHub usernames in `.github/CODEOWNERS`.
4. Require a code-owner review, unless you are still working alone.
5. Keep deploy keys out of ordinary CI. A merge must not deploy by itself.

## First coding slice

When the website or server first gets a real stack:

1. Write the acceptance checks before the code.
2. Review those checks, then commit them.
3. After the slice is accepted as done, lock those checks. Later work must still pass them.
4. Update `scripts/check.sh` in that repo with the real test, lint, and build commands.
5. Rewrite `.claude/skills/verify/SKILL.md` and `.cursor/skills/verify/SKILL.md` with the commands that start the app.
6. When a tests folder exists, add a deny rule that stops the agent from editing those checks during build and proof.
7. Leave merge, deploy, live orders, and charges to a founder.
