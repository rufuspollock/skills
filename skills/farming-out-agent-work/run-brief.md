# Run file and brief

Read at step 5 of [SKILL.md](SKILL.md). Layout of `day/YYYY-MM-DD-agent-runs.md`, in this order. Aim for one screen before the briefs.

## Layout, with example

```md
Agent runs for Sat 5 Dec: budget 4 runs. Checked 9 repos (project files, then each repo's last 15 commits and files); task lists used as hints only.

## Rules for every run
(the list below)

## Runs

| # | Build | Repo / project | Level | State checked | Done when |
| :-- | :-- | :-- | :-- | :-- | :-- |
| 1 | **Tree editor.** Viewer to usable editor: drag branches, edit nodes, Markdown import and export | `acme/trees` ([[2026-tree-workspace]], next) | R1 | Viewer exists, last commit 20 Nov; no editing code in `src/` | User opens a real tree, restructures it, saves to Markdown |
| 2 | **Film picker web app** | `me/whattowatch` (no project; my idea from `data.md`) | R1 | Only idea and data notes | Runs locally on a few thousand films |

Order: 1 and 2 now; 3 when one finishes.

## Needs you first

- **Landing page direction (R2), 15 min, releases 2 runs.** Questions: which of the two audiences in `pitch.md` comes first? Is pricing on the page?

## Briefs
(one per run)

## Left out on purpose

- Taste work: novel plotting, critique essays.
- Done or in flight: course modules (shipped 3 Nov; 150 stale open tasks, for the next sweep to close).
- Failed a gate: CRM import (needs production credentials).
```

## Rules for every run

Adapt to the user's conventions, and write them once at the top of the file.

- Own worktree and branch, cut from `origin/<base>` after a fetch; do not pull the main checkout.
- No publishing, posting, sending, production deploys, spending or deleting; no new services or accounts. Push your own branch (never `main`) or open a PR only if that repo's AGENTS.md allows it and a push does not publish; otherwise leave the branch local and say so.
- No review file: log follow-ups as new tasks in the repo's tracker (in Beads, `discovered-from` the run's bead) and put the run's notes on the run's task (`bd update <id> --append-notes`); do not claim or close tasks. With no tracker, notes go in the PR description, or the final message if there is no PR.
- Taste calls: build the simplest sensible version, list alternatives in the notes, do not stop to ask.
- First step: re-check the stated state. If the work is done or has changed, stop and write a note.
- If blocked about 20 minutes on one thing, or the Done when is out of reach, write up where it stands and stop.
- If another session is editing the same files, stop and write a note.
- End with the notes: what to try, how to run it, evidence (test output pasted in; screenshots committed on the branch under `review/`, not inside a published content folder, and linked), defaults taken, open questions.

## Brief

Only what is particular to the run. A fresh agent with the brief, the rules and the repo should have no question to ask. Context as paths, not pasted text. Give parallel runs different ports.

```md
### 2. Reports site: v2 to launch-ready

Repo: ~/src/acme/reports · Base: origin/main · Branch: launch-ready · Port: 3002 · R1
**Goal:** the first report live end to end on a local preview, so launch only needs a go.
**Source:** project `done_when` ("first report published with paragraph links"); `docs/NOW.md`.
**State checked:** last commit 24 Nov (PDF pipeline); `/about` missing; report Markdown not yet rendered.
**Done when:** `npm run build` passes · report page renders with paragraph links · `/about` exists · the user can open the local preview.
**Run/test:** `npm install`, `npm run dev -- -p 3002`, `npm test`.
**Owns:** `app/`, `content/reports/first/`. **Not:** deploy config, other reports.
**Defaults:** about-page copy from the README; share image = report cover.
```
