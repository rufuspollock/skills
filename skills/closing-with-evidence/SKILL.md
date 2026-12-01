---
name: closing-with-evidence
description: Use before marking a project, Beads issue or GitHub issue done, and whenever someone asks "is this done?", "can we close this?", "close this project", "certify this is done", or reviews projects at a week close or project review and finds rows that may be finished or stale. Not for session close-out (use close-out) or for writing done-when criteria in the first place.
license: MIT
metadata:
  author: rgrp
  status: draft
  origin: Rufus, 30 Nov 2026, after Asdra's W49 week plan showed stale project rows (Zoom archive, farm trees); builds on https://tao.rufuspollock.com/Issues (Closing Issues) and https://tao.rufuspollock.com/Definition+of+Done
---

# Closing with evidence

Nothing is closed on belief. Before an item is marked done, every done-when item gets a pointer to *why* we think it is done: a link someone else can open, or a short factual note of who said what and when. An item without evidence blocks closing. Example: in the Zoom archive project (life-itself/ops, `projects/2628-zoom-recordings.md`, commit `ada9375`) everyone believed it finished; the check found Monday's scheduled run had not fired.

## 1. Find the done-when items

- **Project record:** front matter `done_when`, the one place it lives. If it is still one string, split it into a list of items, clauses copied verbatim (no new claims). If the body has a `## Done when` section, move its items and any evidence into the front matter list and delete the section.
- **Beads issue:** acceptance criteria (`bd show <id>`), else the description.
- **GitHub issue:** the `## Acceptance` checklist, else the job story.
- None: stop and propose one to the owner. Don't certify against your own guess.

## 2. Check each item now

Open the artefact that would show it. A past status note, a closed child bead or someone's memory is not proof when an artefact exists.

- **Link** to the thing itself: page, Drive folder, commit or PR, Action run, sent email or chat message, receipt. If the link expires or needs a login others lack (Action logs, admin pages), also write the figure or commit a screenshot.
- **Factual note** (what, who said it, date): `done` only when no artefact should exist (a tree is in the ground, a verbal agreement). If one should (receipt, list), the item stays `in-progress` until it is linked. "Confirmed in another chat" is not a note: it needs who, where and when.
- **Recurring items** ("runs weekly"): the last two scheduled runs, each on time (within an hour of schedule) and doing real work. A run that processed nothing shows only that the schedule fired.
- **Read what the evidence says.** A run marked "ok" whose log says "9 left in Zoom" stays `in-progress` until explained.
- **Silent failures:** if it broke, would anyone know? If not, that is a gap: `in-progress` until covered.

## 3. Write the evidence on each item

Each `done_when` item gets `status`, `checked` (date of your check) and `evidence` (link or note; Markdown links are fine). One status per item, the least finished of its parts. An item with no `status` is not started.

| `status` | Means | Espanso mark |
|---|---|---|
| `done` | done, and the evidence shows it | ✅ |
| `wontfix` | decided not to do it; evidence says why and who decided | ✅ ❌ |
| `in-progress` | partly done or partly shown, or claimed but not evidenced; say what is missing | 🚧 |
| `blocked` | waiting on something; say what | ⛔ |
| `moved` | moved to another project or bead; link it | 🚚 |

```yaml
done_when:
  - item: "New recordings reach the raw content store automatically each week, verified, with no manual steps."
    status: in-progress
    checked: 2026-11-30
    evidence: "[run 26 Nov](https://github.com/life-itself/ops/actions/runs/45859995500) clean but 10.5 h late and archived 0 files; Mon 30 Nov 06:00 UTC run had not started by 16:21 UTC"
  - item: "Someone is told when a run fails."
    status: done
    checked: 2026-11-30
    evidence: "GitHub failed-run email (commit 79a9563)"
```

Beads issues and GitHub issues have no front matter: use the espanso marks there, bold on the item's line, e.g. `**✅2026-11-30 [FAQ](https://…), commit abc1234**` (details in [closing.md](closing.md)).

## 4. Decide

- **Every item `done`, `wontfix` or `moved`:** close (step 5).
- **Anything else:** do not close. Save the evidence anyway, add a dated status note naming what is missing and what would close it, and tell the owner (the record's `owner`, else the person who asked). Example: "Not closed: Mon 30 Nov run missing; Zoom storage unchecked. Close once two scheduled runs land on time and storage is confirmed."
- **Owner closes anyway:** only the owner can decide an item won't be done. Record it on the item: `status: wontfix`, `evidence: "deer fencing covers it (Rufus, 2 Dec)"`, or `status: moved` with a link to the follow-up project or bead.
- **Already marked done but evidence fails:** don't reopen silently. Write the evidence, then tell the owner what is missing and recommend reopening or marking the open items `wontfix`; reopen only on their yes.

Don't edit the done-when to make it pass; changing it is the owner's decision, recorded in a status note.

## 5. Close

The evidence stays in the record; the close points to it, starting with an outcome word: `FIXED`, `WONTFIX`, `DUPLICATE` or `INVALID` ([Tao: Issues](https://tao.rufuspollock.com/Issues)). Commands and examples per tracker (project front matter and archive, `bd close -r`, GitHub closing comment): read [closing.md](closing.md) before closing.

Report per item (mark, one line), then: closed (with commit or link), or not closed and what evidence is missing.

## Common mistakes

- Closing because the epic or child beads are closed: they track tasks, not the outcome.
- Evidence in the chat report but not written into the record, so the next reviewer checks again.
