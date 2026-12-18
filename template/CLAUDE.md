# {{PROJECT}}: rules for Claude (read this first)

Plan: `docs/PLAN.md` (create it with the `architect` agent before coding). Tickets: `TASKS.md`. Longer guidelines live in `docs/` (list at the end).

This file names only files that exist today. When a command or folder is added, add it here in the same commit.

## Rules
1. Every piece of work has a ticket in `TASKS.md`. Tick it only with proof (a command output or a link) written next to it. Recount the count line after every change.
2. One ticket, one branch `wave/<name>`, each in its own git worktree created from `origin/{{INTEGRATION_BRANCH}}`, never from a stale local branch (`scripts/new-ticket-branch.sh <name>`). Inside a worktree never switch the branch. Commit as the repo owner's account.
3. Branch flow: feature, then `{{INTEGRATION_BRANCH}}`, then `main`. Raise the PR and merge it into `{{INTEGRATION_BRANCH}}` yourself once rules 13 and 14 are met. Publish `main` yourself only after the change is tested on the lower environments. Tag and write the changelog after every merge to `main`. Never force push. Before every PR run `scripts/pr-links.sh <branch>`: it fetches, checks merge conflicts at both levels and prints the compare links. Fix conflicts first.
4. Before every PR run the reviewers in `.claude/agents/`: `code-reviewer`, `security-reviewer`, `qa-reviewer`. Use `architect` before a non-trivial change. Fix or record every finding in the PR description.
5. Never write a secret, key, password or connection string in any file, log or chat. Secrets live in git-ignored env files and in host settings that the owner enters. Never ask the owner to paste a secret into chat. Public settings (URLs, bucket names) are fine and Claude may set them.
6. Use the tools you already have (database, host, browser and design MCPs, git, Playwright) yourself. Come to the owner only for owner-only steps: secrets and keys, GitHub Releases, host or account settings. Say exactly what is blocked and why. Do not ask for something twice.
7. Claims need command output. If a test did not run, say so. Do not write "passes", "works" or "deployed" without a run you can show.
8. Plain simple English in docs and replies: short sentences.
9. Log every AI failure the same day in `docs/AI-DEVELOPMENT.md` (what went wrong, how it was found, the fix).
10. Do not edit `.claude/settings.json`, `.githooks/` or CI without saying so in the PR.

## Analyse, test, verify
11. When a change includes SQL, run it yourself on the live database through the database MCP, then prove it with a query. Scripts must be safe to run many times and touch only this project's schema.
12. After a deploy, check the host: deploy status `live` and the health endpoint `ok`. Do not say "deployed" before both.
13. Analyse first. Before coding, write the list of scenarios the ticket touches: roles, file types and sizes, empty and error cases, a slow or busy service, a restart or redeploy, a sleeping free-tier host. A PR with two or three changes and no such list is not allowed. Put the list and the result of each scenario in the PR.
14. Test with real inputs, not inputs you wrote to match the code. Use the owner's real files and natural questions. For every row or copy a feature creates, read the database and show it. After each live action read the host logs for 4xx, 5xx and timeouts. Test each role that should and should not see the data, through the real UI when there is one. A "202" or "started" only means queued. State plainly what was not tested.
15. Anything that calls another service must survive it being slow or busy: a long timeout and a retry on 429 and 502-504. Uploaded files go on durable storage, never only on a host disk that a redeploy wipes.
16. Watch long-running work (deploys, background shells, agents). Check status often, say what you see, and fix a stuck or failed one (retry the deploy, restart the task) without waiting to be asked. Give the owner a short status when something takes more than a few minutes.

## Definition of done (a ticket)
Code and tests pass locally (exact counts), the scenario list is tested and written down, docs updated, reviewers run, ticket ticked with proof, count line recounted, deploy and health checked.

## Guidelines (docs/)
`BRANCH-STRATEGY.md`, `TESTING-HARNESS.md`, `DEPLOYMENT.md`, `MCP-SETUP.md`, `DESIGN-AND-PLANNING.md`, `INTEGRATION-CHECKLIST.md`, `LESSONS-LEARNED.md`, `AI-DEVELOPMENT.md`.
