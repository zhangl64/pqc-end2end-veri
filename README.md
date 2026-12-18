# pqc-end2end-veri: end-to-end SW-HW verification of PQC (PAUSED)

One autonomous "PhD student" working on end-to-end software-hardware verification of PQC implementations. Currently PAUSED until the pilot (pqc-verif-agent) finishes; TOPIC.md holds the initial research plan.
You steer it through three files: TOPIC.md (direction), FEEDBACK.md (comments), STATE.md (gate approvals).

## Start (about 30 minutes)

1. Put this folder on the machine that will run the agent, ideally inside a container, VM
   or dedicated user account, because the agent runs shell commands unattended.
2. Install Claude Code and sign in. Run `claude --help` and confirm the flags used in
   scripts/run_once.sh exist in your version; adjust if not.
3. Create the project's own workspace and private GitHub repo:
   `bash scripts/new_project.sh <github-org> pqc-impl-verification`
   Then give the agent a fine-grained GitHub token limited to that one repo
   (Contents: read/write, Pull requests: read/write) and protect `main` so only you merge.
4. Read TOPIC.md and edit anything you disagree with. This is the only brief the agent gets.
5. First run by hand, watching it: `claude` then type "Read CLAUDE.md and do one session."
6. Do 3 to 5 supervised sessions. Fix CLAUDE.md whenever the agent does something you
   would correct in a student.
7. Then go unattended: `bash scripts/run_once.sh`, and later schedule it (cron, e.g. every
   4 hours). The script refuses to run while the agent is waiting at a gate.

## Your weekly routine

- Read DIGEST.md (one page, rewritten every session).
- Write comments in FEEDBACK.md under "New". The agent moves them to "Addressed" with a reply.
- At a gate: review the agent's pull request, then set `gate: APPROVED` or `gate: REVISE` in
  STATE.md on `main` and merge. Only you edit that line.

## One project = one workspace + one GitHub repo

This folder is the template. Each project gets its own copy in its own directory (ideally
its own container) and its own private repo. A follow-up paper is a new project, created
with scripts/new_project.sh and linked to its parent in TOPIC.md.

## Layout

CLAUDE.md               agent instructions and stage machine
TOPIC.md                your research direction and constraints
STATE.md                current stage, gate status, next actions
FEEDBACK.md             your comments
DIGEST.md               agent's advisor-meeting summary (created on first run)
lab-notebook/           one dated entry per session, failures included
refs/                   literature notes; seed-papers.md is filled in
specs/, rtl/            interface specs and pinned hardware sources
proofs/                 specs, proof scripts, harnesses, with a Makefile `make check`
paper/                  LaTeX
.claude/agents/         the independent reviewer
reviews/                reviewer reports and developer responses, per stage
scripts/run_once.sh     one unattended session (exits while PAUSED)
