# Test log

## 2026-11-30: dry run on the Zoom archive project (read-only)

Target: life-itself/ops `projects/2628-zoom-recordings.md`, asked "is this done, can we close it?". Fresh Sonnet subagent, first draft of the skill, read-only (gh run list, run log, `bd show`).

Result: **do not close.** Per item:

- Backlog archived, cleared, cloud recording back on: ◐. 26 Nov run verified 87 files in Drive, 0 left in Zoom; Zoom storage figure and cloud recording not shown.
- Weekly runs with no manual steps: ❌/◐. 23 Nov scheduled run failed; 26 Nov scheduled run started 10.5 h late and archived 0 files; no Mon 30 Nov run. Its log also says "9 left in Zoom" while marked ok, unexplained.
- Someone told on failure: ◐. Failed-run email tested (ops-ofg, commit 79a9563); a run that never starts sends nothing.

It also found the record had been set `status: done` one minute after the evidence commit (c4607e1, "confirmed in another chat").

Gaps the run exposed, fixed in the second draft: what to do when a record is already done but evidence fails; one mark per item (worst of parts); what "on time" and "works" mean for recurring jobs (last two runs, within an hour, real work); reading logs for contradictions; vague confirmations don't count as notes; where evidence goes for Beads and GitHub without a record file. A strong-model critique also cut SKILL.md and settled when a factual note is ✅ versus ◐.

Not yet re-run with the second draft.

## 2026-11-30: marks and placement revised (Rufus)

Marks now follow Rufus's espanso snippets (`dotfiles/espanso/match/base.yml`): ✅ done, ✅ ❌ decided not to do (wontfix), 🚧 in progress or not yet evidenced, ⛔ blocked, 🚚 moved; no mark = not started (◐, ⚠️ and "❌ not yet" dropped). Evidence goes in bold on the same line as a body done-when item, or as an `evidence` subitem when done_when is in front matter. In the new marks the Zoom dry run above would read 🚧 / 🚧 / 🚧.

## 2026-12-01: front matter only (Rufus)

Rufus chose one place for done-when: front matter, as a list of items with `status` (done, wontfix, in-progress, blocked, moved), `checked` and `evidence`. No body section, so no drift. The espanso marks stay for Beads and GitHub issues. Portfolio data model updated to match. Planning scripts (life-itself/planning) still expect a string: separate change.
