# Branch strategy

```
wave/<name>  ->  develop (or develop01)  ->  main  ->  tag + changelog
 (one ticket)     (integration, tested)     (release, deploys)
```

- Never branch from a stale local branch. Always `git fetch`, then branch from `origin/<integration>`: `scripts/new-ticket-branch.sh <name>`.
- One ticket = one branch = one worktree (`.worktrees/<name>`, git-ignored). Never switch branches inside a worktree.
- Never force push. Never reset a shared branch.
- **Before every PR:** `scripts/pr-links.sh <branch>`. It checks merge conflicts for feature -> integration and integration -> main, and prints compare links. Fix conflicts first.
- **Before every PR:** run `code-reviewer`, `security-reviewer`, `qa-reviewer`. Put findings and the scenario results in the PR description.
- Merge into the integration branch after tests pass. Publish `main` only after the change is tested on the lower environment.
- After every merge to `main`: tag (`vX.Y.Z`), changelog entry, release notes. Check the host: deploy `live`, health `ok`.
- If the account cannot create PRs from the terminal, give the owner the compare links instead.
- Commit as the repo owner's account, small commits, plain messages.

Setting the integration branch name: `INTEGRATION_BRANCH=develop01 ./setup.sh` (default `develop`).
