# repo-guidelines

A starter kit for new projects built with Claude Code. One command copies the rules, agents, branch strategy, testing harness, deployment notes and lessons learned into your project, so you do not retype them.

## Use it (one line)

Inside your new project folder:

```bash
curl -fsSL https://raw.githubusercontent.com/shr1-live/repo-guidelines/develop/setup.sh | bash
```

Windows PowerShell (needs Git for Windows):

```powershell
irm https://raw.githubusercontent.com/shr1-live/repo-guidelines/develop/setup.ps1 | iex
```

Options: `PROJECT=my-app INTEGRATION_BRANCH=develop01 curl ... | bash`.
It never overwrites an existing file, so it is safe to run again.

## What you get

| Path | What it is |
|---|---|
| `CLAUDE.md` | 16 rules: tickets, branches, reviewers, secrets, use your tools, evidence, analyse first, real-input testing, integrations, watching long work |
| `AGENTS.md` | commands and layout for any coding agent |
| `TASKS.md` | task list with proof and a count line |
| `.claude/agents/` | architect, dev, code-reviewer, security-reviewer, qa-reviewer, devops, task-manager |
| `.claude/commands/` | `/check`, `/new-ticket`, `/release` |
| `.claude/settings.json` | deny rules: no secret reads, no force push, no `reset --hard` |
| `.githooks/pre-commit` | blocks a commit that contains a key or an env file (turned on for you) |
| `.github/workflows/ci.yml` | secret scan plus a build and test placeholder |
| `scripts/pr-links.sh` | fetches, checks merge conflicts at both levels, prints compare links |
| `scripts/new-ticket-branch.sh` | new worktree and branch from `origin/<integration>` |
| `docs/` | BRANCH-STRATEGY, TESTING-HARNESS, DEPLOYMENT, MCP-SETUP, DESIGN-AND-PLANNING, INTEGRATION-CHECKLIST, LESSONS-LEARNED, AI-DEVELOPMENT, PLAN, plus `CHANGELOG.md` |

## After setup

1. Open Claude Code in the project and say: "read CLAUDE.md, then run the architect agent to write docs/PLAN.md".
2. Add the MCP tools you need (`docs/MCP-SETUP.md`).
3. Set your commands in `AGENTS.md`.
4. For every ticket: `scripts/new-ticket-branch.sh <name>`, work, run the three reviewers, `scripts/pr-links.sh <branch>`.

## Why these rules exist

See `template/docs/LESSONS-LEARNED.md`: each rule comes from a real mistake (untested real input, timeouts and busy services, files lost on redeploy, stale branches, claims without proof).

## Keep it current

When a new mistake teaches something, add it to `template/docs/LESSONS-LEARNED.md` and the matching rule in `template/CLAUDE.md`, then push to `develop`.

Licence: Apache 2.0.
