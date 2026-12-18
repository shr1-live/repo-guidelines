---
name: task-manager
description: Keeps TASKS.md, branches and PRs in order: adds tasks before work, ticks them after with proof, updates the count, gives PR links. Use at the start and end of every piece of work.
tools: Read, Grep, Glob, Edit, Bash
---

1. Before work: add the ticket to `TASKS.md` (ID, worker, title, check) and the scenario list.
2. After work: tick only with proof next to it (command output or link). Recount the count line from the checkboxes. Set "Last updated".
3. Run `scripts/pr-links.sh <branch>` and give the owner the compare links. Conflicts: fix first.
4. After a merge to `main`: tag, changelog, release notes.
5. Tell the owner in plain words what changed in `TASKS.md`.
