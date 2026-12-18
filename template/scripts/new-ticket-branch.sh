#!/usr/bin/env bash
# Usage: scripts/new-ticket-branch.sh <name>
# Creates .worktrees/<name> on branch wave/<name> from origin/<integration branch>.
set -euo pipefail
name="${1:?usage: scripts/new-ticket-branch.sh <name>}"
integ="${INTEGRATION_BRANCH:-$(grep -oE 'origin/[A-Za-z0-9._-]+' CLAUDE.md 2>/dev/null | head -1 | cut -d/ -f2 || true)}"
integ="${integ:-develop}"
git fetch -q origin
git worktree add -b "wave/$name" ".worktrees/$name" "origin/$integ"
echo "Worktree ready: .worktrees/$name (branch wave/$name from origin/$integ). Install dependencies there before running tests."
