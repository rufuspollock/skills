---
name: project-planning
description: Choosing the right planning method for a new piece of work and keeping the planning on track across sessions. Use FIRST, before brainstorming or any design skill, when someone starts or describes a new project or mini-project (a product, site, explainer, event, campaign, significant area of work, infrastructure, team process), even if they call it quick or only ask for "options", "ideas" or "how to do it"; says "let's plan this", "plan this properly", "how should we plan this?", "which planning process?"; or comes back with "resume planning" or a file carrying a `Planning:` line. Not for routine features or bug fixes, for planning a week or day (planning), or for ranking work across projects (plan-for-delegation).
license: MIT
metadata:
  author: rgrp
  status: draft
  origin: Rufus Pollock's planning practice; the SCQ interview that used to live here is now the scq skill
---

# Project planning: pick the method, keep the thread

Pick the lightest method that fits, start it, and record in the plan file where the planning has got to. The methods do the planning; this skill routes, resumes and closes.

## 1. Orient (silent)

Find the plan file: the file that already has this work's `Planning:` line (search for it); else its project file; else `docs/plans/YYYY-MM-DD-<topic>.md`. In a repo with a `projects/` portfolio and no file for this work, create one the way the `portfolio` skill does (or copy how the existing files do it). If it has a `Planning:` line, go to step 4.

## 2. Pick one route

| Signs | Route |
|---|---|
| Routine: a feature, a fix, a chore | No planning: say so in a line and do the work |
| The outcome is clear and the work is mostly known steps | `natural-planning` |
| Unclear or disputed what the problem is; several people must agree; the owner keeps reaching for solutions | `scq` (it names its own next step) |
| Something to find out or choose before any plan | `scq`, then a question tree |
| A goal that matters and is stuck: tried before, keeps slipping, people pulling different ways | `scq`, then the Logical Thinking Process (LTP) |
| The problem is clear and the work is headed for AI agents | `plan-for-delegation` (spec) |

Between two routes, take the lighter: each method says when to go up. Open the reply with the route in one line, with the reason and the alternative, then start in the same reply. No menu and no waiting for a choice, unless the owner asks what the options are.

> Route: SCQ, then natural planning. You know roughly what you want, but two aims are competing. Say "LTP" if this is bigger than it looks.

**Triggered without being asked** (the owner described new work and asked for something else, such as options): use `scq` or `natural-planning` only, drafted from what they already said, in the same reply. With `scq`, stop at the question: what they asked for comes after their yes, with no options or sketches before it, and "skip" goes straight there. With `natural-planning`, show the whole plan and stop before filing. Write no file until the yes. Never start a question tree or LTP unasked; recommend it in one line.

## 3. Run it

- **In this thread:** `scq`, `natural-planning`, the question tree. The owner's yes to one stage starts the next one you announced. Follow the skill itself; if it isn't installed, read `https://raw.githubusercontent.com/rufuspollock/skills/main/skills/<name>/SKILL.md`.
- **In a new thread:** LTP, always; it is long and needs room. It uses the [Reason Commons skills](https://github.com/reasoncommons/reasoncommons/tree/main/skills). Give the owner this to paste; open the session yourself only if asked.

  ```text
  Read and follow the ltp-v2 skill (installed, or at https://github.com/reasoncommons/reasoncommons/tree/main/skills/ltp-v2) on <path>. Start from the signed-off SCQ there; don't re-ask it. When the actions are agreed, put a link to the result on the Planning: line of <path> and tell me to resume planning.
  ```

- **After every stage** add to the `Planning:` line above the planning sections of the plan file. It is the only state: `Planning: scq (signed off 2026-12-06) > question tree (done 2026-12-08) > LTP (next, new thread)`.

## 4. Resume

Read the `Planning:` line and what it links. Say in one line where things stand, then do the next stage. If a stage ran elsewhere, check its result first: does it answer the SCQ's question and meet its criteria? If not, say where it falls short.

## 5. Close: next actions

Planning is done when the work has its first next actions (at most five) in the task tracker, each traced to the plan. `natural-planning` files its own. After a question tree, each open branch that needs work becomes one action ("Find out…"); after LTP, take its first actions. Show them and wait for the owner's OK before writing anything. Then file them: where the repo uses Beads (a `.beads/` folder), as issues with that repo's labels, never a Markdown list; otherwise as a `### Next actions` list in the plan file. Add `> done <date>` to the end of the `Planning:` line; keep the earlier stages.
