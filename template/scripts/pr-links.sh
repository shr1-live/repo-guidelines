#!/usr/bin/env bash
# Usage: scripts/pr-links.sh <feature-branch>
# Integration branch: $INTEGRATION_BRANCH, else the first origin/<x> named in CLAUDE.md, else develop.
set -euo pipefail
head="${1:?usage: scripts/pr-links.sh <feature-branch>}"
integ="${INTEGRATION_BRANCH:-$(grep -oE 'origin/[A-Za-z0-9._-]+' CLAUDE.md 2>/dev/null | head -1 | cut -d/ -f2 || true)}"
integ="${integ:-develop}"
git fetch -q origin
slug="$(git remote get-url origin | sed -E 's#(git@github.com:|https://github.com/)##; s#\.git$##')"
check() { # base head
  if out="$(git merge-tree --write-tree --name-only "origin/$1" "origin/$2" 2>&1)"; then
    echo "no conflicts: $2 -> $1"
  else
    echo "CONFLICTS: $2 -> $1"; echo "$out" | sed -n '2,12p'; return 1
  fi
}
rc=0
check "$integ" "$head" || rc=1
check main "$integ" || rc=1
echo
echo "Feature into $integ: https://github.com/$slug/compare/$integ...$head?expand=1"
echo "$integ into main:  https://github.com/$slug/compare/main...$integ?expand=1"
exit $rc
