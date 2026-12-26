---
name: project-planning
description: Planning a new project by writing its brief - situation, complication and question (SCQ), done-when and a first question tree - then keeping the planning on track across sessions. Use FIRST, before brainstorming or any design skill, when someone says "do my project planning", "let's plan this", "I'm setting up a project" or "plan this properly"; when someone starts or describes a new project or mini-project (a product, site, explainer, event, campaign, significant area of work, infrastructure, team process), even if they call it quick or only ask for "options", "ideas" or "how to do it"; asks "which planning process?"; or comes back with "resume planning" or a file carrying a `Planning:` line. Not for routine features or bug fixes, for planning a week or day (planning), or for ranking work across projects (plan-for-delegation).
license: MIT
metadata:
  author: rgrp
  status: draft
  origin: Rufus Pollock's planning practice; the SCQ method is in the scq skill
---

# Project planning: SCQ first, written up as a brief

Planning a project starts with the SCQ. Go straight into it: no menu of methods, no choosing step. The result is a brief the owner signs off. Then pick what comes next, and record in the file where the planning has got to.

## 1. Orient (silent)

Find the plan file: the file that already has this work's `Planning:` line (search for it); else its project file; else `docs/plans/YYYY-MM-DD-<topic>.md`. In a repo with a `projects/` portfolio and no file for this work, the brief will be a new project file, named and fronted the way the `portfolio` skill does it (or the way the existing files do). If the file has a `Planning:` line, go to step 4.

## 2. Write the brief

Follow the `scq` skill, and add done-when and a first question tree. Draft all of it in the first reply from what the owner said, then one sign-off for the whole brief: "Is this the question, and is this what done looks like? Anything to change?". Write the file on their yes, or before it if they asked for project planning (marked `Status: draft`).

The brief, in this order:

1. **Done when:** 2–4 results someone else could check, taken from the question and its criteria, marked `(guess)` where the owner didn't say. Results, not a chosen solution. They go in the `done_when` frontmatter field of a project file; elsewhere, in a `Done when:` list under the title.
2. **`Planning:` line.**
3. **SCQ:** situation, complication, question and criteria, as `scq` lays them out.
4. **Question tree:** 3–5 branches, drafted with `scq`'s [question-tree.md](../scq/question-tree.md), in place of its Open questions. One level is enough to start.
5. **Ideas offered (parked).**

Tasks are not part of the brief; they come in step 5.

**Exceptions to SCQ first:**

- Routine work (a feature, a fix, a chore): no planning. Say so in a line and do it.
- The owner asks for a GTD, natural or quick plan: `natural-planning`.
- Nothing is in the way; it is just things to do: say you can't find a complication and offer `natural-planning` in one line. Don't invent a problem, and don't switch without a yes.
- The owner asks which process to use: name SCQ as the default and the others in a line each, then wait.

**Triggered without being asked** (the owner described new work and asked for something else, such as options): reply with the SCQ's three sentences, the done-when and the gaps, drafted from what they already said; no tree. Stop at the question: what they asked for comes after their yes, with no options or sketches before it, and "skip" goes straight there. Write no file until the yes.

## 3. After sign-off: what next

Recommend one in a line and start it on the owner's yes.

| The question | Next |
|---|---|
| What to do is settled; it needs carrying out | `natural-planning`, starting from the brief |
| Something to find out or choose first | Answer the tree's open branches, splitting them further where needed |
| A goal that matters and is stuck: tried before, keeps slipping, people pulling different ways | The Logical Thinking Process (LTP) |
| The work is headed for AI agents | `plan-for-delegation` (spec) |

- **LTP always runs in a new thread;** it is long and needs room. It uses the [Reason Commons skills](https://github.com/reasoncommons/reasoncommons/tree/main/skills). Give the owner this to paste; open the session yourself only if asked.

  ```text
  Read and follow the ltp skill (installed, or at https://github.com/reasoncommons/reasoncommons/tree/main/skills/ltp) on <path>. Start from the signed-off SCQ there; don't re-ask it. When the actions are agreed, put a link to the result on the Planning: line of <path> and tell me to resume planning.
  ```

- The rest run in this thread. If a skill isn't installed, read `https://raw.githubusercontent.com/rufuspollock/skills/main/skills/<name>/SKILL.md`.
- **Critique every plan before showing it**, not only the SCQ. A fresh subagent on a strong model reads the plan, the signed-off SCQ and the owner's words, and answers: does this answer the question, what will go wrong, what can be cut, which claims have no evidence? Fix what holds up; tell the owner in one line what changed and where you disagree. Critique again after a substantial redraft. Skip it for a `natural-planning` quick plan.
- **After every stage** add to the `Planning:` line. It is the only state: `Planning: brief (signed off 2026-12-06) > LTP (next, new thread)`.

## 4. Resume

Read the `Planning:` line and what it links. Say in one line where things stand, then do the next stage. If a stage ran elsewhere, check its result first: does it answer the SCQ's question, meet its criteria and reach the done-when? If not, say where it falls short.

## 5. Close: next actions

Planning is done when the work has its first next actions (at most five) in the task tracker, each traced to the plan. `natural-planning` files its own. From a question tree, each open branch that needs work becomes one action ("Find out…"); after LTP, take its first actions. Show them and wait for the owner's OK before writing anything. Then file them: where the repo uses Beads (a `.beads/` folder), as issues with that repo's labels, never a Markdown list; otherwise as a `### Next actions` list in the plan file. Add `> done <date>` to the end of the `Planning:` line; keep the earlier stages.
