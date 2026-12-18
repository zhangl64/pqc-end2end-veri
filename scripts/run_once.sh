#!/usr/bin/env bash
# One unattended session. Do not schedule while STATE.md says status: PAUSED.
set -euo pipefail
cd "$(dirname "$0")/.."
git fetch -q origin && git checkout -q agent && git merge -q --no-edit origin/main || true

has_feedback() { grep -q '^- ' <(sed -n '/^## New/,/^## Addressed/p' FEEDBACK.md); }
if grep -q '^status: PAUSED' STATE.md && ! has_feedback; then
  echo "Project is PAUSED and there is no new feedback. Nothing to do."; exit 0
fi
if grep -q '^gate: WAITING' STATE.md && ! has_feedback; then
  echo "Agent is waiting at a gate and there is no new feedback. Nothing to do."; exit 0
fi

mkdir -p logs
timeout 3h claude -p "Read CLAUDE.md and do one session exactly as it describes." \
  --allowedTools "Read,Write,Edit,Glob,Grep,Bash,WebSearch,WebFetch,Task" \
  --permission-mode acceptEdits \
  --max-turns 100 \
  --output-format json > "logs/run-$(date +%Y%m%d-%H%M%S).json"
