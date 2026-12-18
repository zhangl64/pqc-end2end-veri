#!/usr/bin/env bash
# Run this yourself (not the agent): creates a new project workspace and private GitHub repo
# from this template. Usage: new_project.sh <github-org-or-user> <project-name> [parent-repo]
set -euo pipefail
ORG="$1"; NAME="$2"; PARENT="${3:-}"
SRC="$(cd "$(dirname "$0")/.." && pwd)"
DEST="${WORKSPACES:-$HOME/research-agents}/$NAME"
[ -e "$DEST" ] && { echo "$DEST already exists"; exit 1; }
mkdir -p "$DEST"
( cd "$SRC" && tar --exclude=.git --exclude='logs/*.json' -cf - . ) | ( cd "$DEST" && tar -xf - )
cd "$DEST"
[ -n "$PARENT" ] && printf '\n## Parent project\n%s\n' "$PARENT" >> TOPIC.md
git init -q -b main && git add -A && git commit -q -m "scaffold from template"
gh repo create "$ORG/$NAME" --private --source=. --remote=origin --push
git checkout -q -b agent && git push -q -u origin agent
echo "Workspace: $DEST   Repo: $ORG/$NAME (private). Now protect main and issue a repo-scoped token."
