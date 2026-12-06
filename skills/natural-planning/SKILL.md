---
name: natural-planning
description: Quick planning of a project whose outcome is roughly known, with the natural planning model from David Allen's Getting Things Done. The backup to `project-planning`, which starts new projects with an SCQ. Use when someone asks for "a GTD plan", "natural planning", "a quick plan", "purpose and principles", "outcome visioning", "brainstorm this and organise it", "what are the next actions on this?", or wants a project off their mind and moving within a few minutes; or when `project-planning` or `scq` routes here. Not for work where the problem itself is unclear or disputed (scq), for processing an inbox or other GTD workflow, or for planning a week or a day (planning).
license: MIT
metadata:
  author: rgrp
  status: draft
  origin: David Allen, Getting Things Done (2001), chapter 3, "Getting projects creatively under way"
---

# Natural planning

Plan the way a mind plans a dinner out: why, what it looks like when it has gone well, ideas, order, first move. Plan only as much as gets the project off the owner's mind. One drafted reply, one round of corrections, then it is written and the actions are filed: five to ten minutes.

## Rules

- **Draft all five steps in the first reply** from what the owner said and what you can read. Never walk through the steps one question at a time.
- **Purpose and outcome are the owner's.** If either is missing, ask for it (at most three asks in the reply) and still draft the rest. Mark anything inferred `(guess)`.
- **Ideas are open to all.** Add your own to the brainstorm, marked `(+)` so the owner can tell them apart.
- **Start from an SCQ if one exists:** its complication gives the purpose, its question the outcome, its criteria the principles; a `done_when` is the outcome. Don't re-ask.
- **Need clarity, go up a step; need action, go down.** If the purpose won't fit one sentence, or two purposes compete, stop and say so: the work needs an `scq` first.

## Steps

1. **Purpose and principles.** Why are we doing this, in one sentence? Test: would it tell you what to cut? Then the principles: "Anyone could run this any way they like, as long as they…" (budget, deadline, standards, what's off-limits). Leave principles out if there are none.
2. **Outcome.** What it looks like done and gone well, in the present tense, as 2–4 points someone else could check. Dates, not "soon".
3. **Brainstorm.** Everything that might need doing, deciding or finding out. Go for quantity; no judging, no ordering. The owner's ideas first, then yours.
4. **Organise.** Group the brainstorm into 3–6 parts and order them by what blocks what. Anything the outcome doesn't need goes under "Later / not doing". Detail only as far as the first actions need.
5. **Next actions.** For each part that can move now, the next physical, visible action: verb first, doable in one sitting, with who does it. If the next step is a decision or more planning, that is the action ("Decide the template with Priya"). At most five in all. What waits on someone else is `Waiting: <who>: <what>`.

Show the plan in chat and end with one ask: "OK to file these actions? Anything to change?".

## Write it

- **The plan** goes in a `## Plan` section of the file that already has this work's `Planning:` line (search for it); else its project file; else `docs/plans/YYYY-MM-DD-<topic>.md`. Outside a repo, chat only. If the project file has a done-when field, put the outcome points there too. The raw brainstorm stays in chat; the file keeps the organised parts.
- **Next actions go in the task tracker.** File them after the owner's OK. Where the repo uses Beads (a `.beads/` folder), create one issue per action with `bd create`, with that repo's labels, and write the epic or label in the plan instead of a list: never a Markdown task list there. With no tracker, keep the `### Next actions` list in the plan.
- Add or update a `Planning:` line above the section, so a later session can resume.
- Never hard-wrap.

```md
Planning: natural-planning (agreed 2027-01-06) > done 2027-01-06

## Plan

**Purpose:** Funders and members see what their support achieved in 2026, so they renew.
**Principles:** Any way that works, as long as the figures match the audited accounts, it costs under £500, and nothing waits on redesigning the main site.
**Outcome, by 31 January 2027:**
- The annual report is live at one link, reads in ten minutes and prints cleanly for the AGM.
- All 14 funders have had it with a personal note, and at least five have replied.
- Members have it in the newsletter.

### Parts
1. Content: figures from the accounts; three member stories; chair's foreword; photos (+).
2. Page: pick a template; build it; check it on a phone (+) and in print.
3. Send-out: funder list; personal notes; newsletter item.

Later / not doing: a translated version; a video summary.

### Next actions
- Email the treasurer for the signed accounts (Sam)
- Message three members to ask for a story (Priya)
- Decide the template with Priya on Thursday's call (Sam)
- List the 14 funder contacts and who knows each one (Priya)

Waiting: the chair: foreword draft, promised for 10 January.
```
