#!/usr/bin/env bash
# One-line setup. Run inside your project folder:
#   curl -fsSL https://raw.githubusercontent.com/shr1-live/repo-guidelines/develop/setup.sh | bash
# Options (environment variables):
#   PROJECT=my-app            project name used in the templates (default: folder name)
#   INTEGRATION_BRANCH=develop  branch between features and main (default: develop)
#   REPO_GUIDELINES_SRC=path  use a local copy instead of cloning (for testing)
#   REPO_GUIDELINES_REF=develop  branch of repo-guidelines to use
# It never overwrites a file that already exists. Safe to run again.
set -euo pipefail

REPO_URL="${REPO_GUIDELINES_URL:-https://github.com/shr1-live/repo-guidelines.git}"
REF="${REPO_GUIDELINES_REF:-develop}"
PROJECT="${PROJECT:-$(basename "$PWD")}"
INTEGRATION_BRANCH="${INTEGRATION_BRANCH:-develop}"

if [ -n "${REPO_GUIDELINES_SRC:-}" ]; then
  SRC="$REPO_GUIDELINES_SRC"
else
  TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
  git clone -q --depth 1 --branch "$REF" "$REPO_URL" "$TMP/rg"
  SRC="$TMP/rg"
fi
TEMPLATE="$SRC/template"
[ -d "$TEMPLATE" ] || { echo "template folder not found in $SRC"; exit 1; }

created=0; skipped=0
while IFS= read -r -d '' f; do
  rel="${f#"$TEMPLATE"/}"
  if [ -e "$rel" ]; then
    echo "skip   $rel (already exists)"; skipped=$((skipped+1)); continue
  fi
  mkdir -p "$(dirname "$rel")"
  sed -e "s/{{PROJECT}}/${PROJECT//\//\\/}/g" -e "s/{{INTEGRATION_BRANCH}}/${INTEGRATION_BRANCH//\//\\/}/g" "$f" > "$rel"
  [ -x "$f" ] && chmod +x "$rel"
  case "$rel" in *.sh|.githooks/*) chmod +x "$rel";; esac
  echo "create $rel"; created=$((created+1))
done < <(find "$TEMPLATE" -type f -print0)

# .gitignore: worktrees and env files
touch .gitignore
for line in ".worktrees/" ".env" ".env.*" "!.env.example" "*.pem" "*.key"; do
  grep -qxF -- "$line" .gitignore || echo "$line" >> .gitignore
done

# git: turn on the pre-commit secret scan
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git config core.hooksPath .githooks
  echo "git: core.hooksPath = .githooks (pre-commit secret scan is on)"
else
  echo "note: not a git repo yet. After 'git init' run: git config core.hooksPath .githooks"
fi

echo
echo "Done: $created created, $skipped skipped. Project=$PROJECT, integration branch=$INTEGRATION_BRANCH"
echo "Next: open Claude Code here and say: read CLAUDE.md, then run the architect agent to write docs/PLAN.md"
echo "MCP tools (database, host, design): see docs/MCP-SETUP.md"
