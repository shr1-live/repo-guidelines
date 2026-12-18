# Lessons learned (from real projects: do not repeat these)

Each line: what went wrong, why, the rule that prevents it.

1. **Told the owner "it works" after testing with my own data.** The feature failed on the owner's real file. Rule: test with the owner's real input, through the real UI (CLAUDE.md 7, 14).
2. **A 5-second timeout and a busy gate on the other service lost half the data.** The first copy arrived, the second got 429 and was dropped silently. Rule: long timeout, retry on 429/502-504, read logs after every live action (15).
3. **I saw 429s and timeouts in the logs and dismissed them as noise.** They were the bug. Rule: every 4xx/5xx/timeout in the logs is explained before "done" (14).
4. **Unit tests used a fake HTTP client that always said 200.** Timeouts and busy answers were never exercised. Rule: add tests for slow, busy and failed paths (TESTING-HARNESS).
5. **Uploaded files were saved to the host disk and wiped on every deploy.** It looked fine until the first redeploy. Rule: durable storage, warn in the log if it is not configured, test a redeploy (15, DEPLOYMENT).
6. **"202 started" taken as success.** Background work had failed. Rule: wait for the result and read the rows.
7. **Only `.txt` tested, owner uploads `.docx`/PDF; only API tested, owner uses the UI; only one role tested.** Rule: scenario list names file types, UI path and every role (13).
8. **Branched from a stale local branch, then hit merge conflicts.** Rule: fetch, branch from `origin/<integration>`, run `scripts/pr-links.sh` before every PR.
9. **Started agents and big work before the owner said go; asked the owner for things I could do myself.** Rule: use the tools you have (6); stop only for secrets, GitHub Releases, host settings.
10. **A deploy hung for 15 minutes and nobody noticed.** Rule: watch long-running work, retry stuck deploys (16).
11. **A key was pasted in chat.** Rule: never ask for secrets; owner enters them in host settings; rotate anything pasted (5).
12. **A free host went to sleep and returned 502 to the demo.** Rule: warm the services before a demo, tests wait up to 90 seconds, clients retry.
13. **Wrote claims in docs that were not true yet.** Rule: docs say only what exists; claims need command output (7).
14. **Same 2-3 small changes in many PRs without analysis.** Rule: analyse first, scenario list in the PR, fewer bigger PRs (13).
15. **AI failures were not written down.** Rule: log each in `docs/AI-DEVELOPMENT.md` the same day (9).

## Faster development habits
- Plan with the architect agent first; the scenario list saves rework.
- Three reviewers in parallel before every PR.
- One worktree per ticket; no branch switching.
- Setup in one command (this repo); do not retype rules.
- Keep `TASKS.md` honest; it is the single place for status.
