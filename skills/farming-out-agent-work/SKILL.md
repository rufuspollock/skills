---
name: farming-out-agent-work
description: Finding work across a portfolio of projects and repos to hand to unattended AI agents, often several in parallel. Use when asked "what can I farm out to agents?", "find work for agents", "what can AI run on its own?", "use up my spare usage", "usage burn", "line up some agent runs", "what could run in parallel?", or for briefs to launch several agent sessions at once. Not for ranking projects for the week (plan-for-delegation sweep), speccing one chosen piece of work (plan-for-delegation spec) or planning a new project (project-planning).
license: MIT
metadata:
  author: rgrp
  status: draft
  origin: https://github.com/rufuspollock/planning/blob/main/projects/2603-farming-out-agent-work.md
---

# Farming out agent work

Output: a ranked shortlist of **runs** (one unattended agent session each) with briefs, plus at most two short sessions with the user that would release more runs. Never offer work that is already done or that needs the user's own taste.

Budget: the number of runs the user asked for, else six. Do not ask.

## 1. Gather from project state, not task lists

Task lists (Beads, issues, `NEXT.md`) go stale: whole plans stay open long after the work shipped. They are hints, never evidence.

1. **Pick repos, 12 at most**, in this order: projects with `status: next`, then `in-progress` (portfolio index, e.g. `portfolio/index.js`; current week note), then `paused` and `backlog` projects and idea files that name a repo (the `workspace` or `github` field), then repos in the user's source folder with commits in the last two months and no project file. Within a group, the repo with the latest commit first. Before spending a slot, drop projects that plainly cannot yield a build (trips, admin, scheduling) and repos not cloned locally (list them as left out); `workspace` wins over `github`. Keep at least three slots for the later groups: ready builds often sit there. Count repos, not projects.
2. **Read what is already lined up.** An earlier run file for the same day or week, and where the user's sessions run (`tmux ls` there, worktrees). Runs already listed count as in flight. A second sweep appends a new batch to the same file and continues its numbering.
3. **Check each repo**, one subagent per repo in parallel, making no working-tree changes: `git fetch`; `git log -15 --format='%cs %s'`; README and plan files; `git worktree list`, branches, PRs; open tasks as hints. It does not pull a dirty or diverged checkout; it reports it. It returns: last commit date and how far the checkout is behind origin, last real feature, what exists, the next build with its **source**, any sign that build is done or in flight, the run and test commands, and what the repo's AGENTS.md says about pushing and whether a push to `main` publishes. No personal details from private repos.

**Source.** Each run cites where the need is written: the project's `done_when` or status note, the repo's README or plan file, or a task whose work you have confirmed is absent from the code (the task merely being open does not count). With no written source it is your idea: say so and rank it last.

## 2. Gates: drop or reshape a run that fails one

1. **Still open.** You can quote repo evidence that it is not done and not in flight (worktrees, branches, PRs, `tmux ls`).
2. **Leaves something to run or view, or works a checked queue.** An app, tool, command, feature, pipeline, render, built file or mockup; or a queue of like items with a validator (proofread pages against scans, recover dead links). Not a report, analysis or plan (except a prep run, below).
3. **Self-checkable.** The agent can tell it is finished without asking: tests pass, the app runs, a preview renders, a stated list of features works. Turn "fix whatever looks off" into a list, or drop it.
4. **Taste-light.** Ask who judges the result. A test, a run or a short look: pass. The user's own voice, argument or aesthetic (fiction, essays, critique, course content, their posts): fail in any form, outlines and question lists included. A functional UI build passes as a normal build. Open-ended look-and-feel or naming with no existing style passes only as an **options run**: one run producing 2–3 alternatives and a comparison.
5. **Safe unattended.** Ends in a local branch and preview. No sending, posting, publishing, production deploys, spending or deleting. "No publishing" beats a repo's own push rule: where a push to `main` deploys a site, the run does not push. If it needs a credential the agent lacks, choose the route that does not, or drop it.
6. **In scope.** Decided by the portfolio's project file, not the repo's GitHub org. Respect the planning repo's rules on what to leave out (team backlogs, meta-work).

## 3. Grade readiness

Try to write the brief's **Done when** and **Defaults** lines, and ask what a wrong default would cost.

| Level | Test | User's time before launch |
| :-- | :-- | :-- |
| **R0** ready now | Done when writes from the repo; no defaults needed | 0 |
| **R1** ready with defaults | A wrong default costs a patch on the same branch | 1–2 min skim |
| **R2** needs answers | A wrong default means the output is thrown away | 10–30 min |
| **R3** needs planning | No Done when can be written | a planning session |

- When unsure between R1 and R2, choose R1 and state the default. A greenfield build with a simple first version is R1.
- An R2 row lists the exact questions, the minutes, and how many runs the answers release. R3 gets one line pointing to `project-planning`.
- **Prep run**: for an R2 item that would pass the gates once answered, "build the options and write the question list" can be an R0 run. Never for voice work. Prep and options runs together: at most two per batch.

## 4. Split and rank

One run per repo. Split a repo only into a queue of like items, each run writing its own files; never two runs that touch the same files (lockfiles and global styles included). A repo with runs already lined up or a live session takes another run only if its owned paths are disjoint; say so in the brief. Bundle several small fixes in one repo into one run, or leave them out.

Rank R0 and R1 runs within the budget: value (a project the user cares about now, and a result they can try) → size (bigger builds first) → shorter review time. R2 items rank by runs released per minute of the user's time. After the budget, name up to three reserves in one line.

## 5. Write it up

Read [run-brief.md](run-brief.md) now: it has the file layout, the rules for every run and the brief template, with an example of each. Write `day/YYYY-MM-DD-agent-runs.md` (or the repo's place for dated plans). Do not commit it until the user has OK'd it.

Reply in the [reply shape](../../docs/reply-shape.md): Summary = runs ready and the top ones; You = which runs to launch (all, or by number) and the top R2 item.

**Launching.** After the user picks, show the exact launch commands (per the user's convention for parallel sessions: which machine, worktree, tmux session `<project>-<track>`, Remote Control) and get a yes before running them. Check first that the repo and its tools exist on that machine. Do not choose a permission mode for the user. Do not change task state; list stale task lists for the next `plan-for-delegation` sweep.

## Mistakes seen

- Proposing 150 open tasks for a course that was finished a month earlier: nobody looked at the repo.
- Offering fiction plotting and a critique essay because the tasks were clear. Clear is not taste-light.
