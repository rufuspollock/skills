---
name: conducting-parallel-sessions
description: Running several live agent sessions on one project from a single conductor session, so the user reads one place instead of flipping between them. Use when asked to "coordinate these sessions", "be the conductor", "run these in parallel and coordinate from here", "give me a tracking board", "what's the status of all the runs?", or when three or more sessions are working at once and the user is losing track. Not for choosing what work to hand to agents (farming-out-agent-work) or for reporting one project against its goal tree (project-status-report).
license: MIT
metadata:
  author: rgrp
  status: draft
  origin: Flowershow backlog day, 2026-12-26 (seven sessions, one conductor)
---

# Conducting parallel sessions

The user reads **this session only**. The conductor starts the others, watches them, checks their claims, and brings back two things: what is ready, and what needs a decision. Worked example, with the board as it changed over a day: [references/flowershow-2026-12-26.md](references/flowershow-2026-12-26.md).

## Start

1. **One task per session, with a written goal and done-check** in the task tracker. Put the rules every session shares in one text and append it to each brief.
2. **Own worktree, own branch, own `hc` terminal** named `<project>-<track>`, with Remote Control on (`hc run --bg --no-parent --name … --cwd … claude --remote-control …`; manual: `hc --skill`). Give the user the links once.
3. **Say where a session must stop:** real money, production data, DNS, new permissions, paid services, anything that can't be undone. Everything else it decides itself, builds, and notes.
4. **Same pipeline for all:** plan → critique by a strong model → build → adversarial review by an agent that didn't write it → conflict check → PR and full tests → merge.
5. **Start the watcher in the same turn:** run [watch-sessions.sh](watch-sessions.sh) under Monitor. It reports a session that goes idle or ends, a merge on `main`, and a half-hour tick. Re-arm it each time it expires. It watches `tmux` sessions only; for one in `hc`, run `hc wait <name>` in the background.

## The board

Post it in chat about every half hour, and sooner when something is ready, stuck or needs a decision. Between boards, one or two lines on what moved.

```
PROJECT BOARD  26 Dec 16:50      ✔ live, checked   ● done   ◐ now   ○ to do

                          Plan  Build  Review  Tests  Merge
NEEDS YOU
  Last-updated date        ●     ●      ●       ●      ◐   #1642  database

IN FINAL TESTS, then I merge
  Domains from the CLI     ●     ●      ●       ◐      ○   #1640

STARTED
  Database fix             ◐     ○      ○       ○      ○

LIVE TODAY
  Custom 404 page          ●     ●      ●       ●      ✔   checked live
  Site-claiming fix        ●     ●      ●       ●      ●   merged, not checked yet
```

- **One row per thing the user would merge or decide on**, not per session. One session may own three rows.
- **Columns are the pipeline stages**, the same for every row. Use `-` where a stage doesn't apply.
- **Group by what happens next**: Needs you, In final tests, Started, Merged today. Put what needs the user first, unless they asked what has landed.
- **Finished items keep their full row**, every stage filled in, with ✔ in the last column once checked on the live site. Never squash them into one line of names.
- **Plain feature names**, then the PR number, then one or two words on the risk ("database", "billing", "conflicts").
- **Under it, only what needs saying**, then at most three asks, each with a recommendation and what happens otherwise.

## While they run

- **Check before you report.** Read the PR's checks, mergeability and diff yourself. A session saying "green" is a claim.
- **Idle does not mean stuck.** It may be waiting on its own reviewer or a test run. Read the screen before telling the user.
- **Greyed text in an idle session's input box is a suggestion, not the user's reply.** Never act on it or relay it as an answer.
- **Relay honestly.** Tell a session which words are the user's decision and which are your own call.
- **Look for conflicts early:** compare changed files across branches at launch, before each PR and after each merge. Give a merge order.
- **Agree the merge rule once, then stop asking.** What the user settled on: "if safe to do so, just do it". The conductor reads the diff and merges what is reviewed, green and easy to undo. Hold what is hard to reverse, removes people's files, emails people or costs money, and say what it does, how to undo it and what could be lost.
- **Merge one at a time, with a live check between:** pages load, and one real use of the product works (publish, edit, see the edit). If the check fails or never finishes, the next merge doesn't go in. A host may drop a build when a newer commit lands, so accept a newer deploy that includes yours.
- **Then use the changed feature itself, live.** Green tests missed two domain bugs that one live try found.
- **When the user is away,** keep a short list of what is held for them, and keep merging the rest.
- **A session at a safety prompt:** don't approve it for the user. Let it block, then ask the session for short, plain commands, one step each, with anything longer in a script file.
- **Watch the machine's load.** One heavy job at a time across all sessions; full suites and stress tests run in CI.
- **Follow-ups go to the session that already knows the code.** Start a new one only for unrelated work.
- **Check who already owns a piece of work** (other trackers, teammates) before proposing it.
- **Close finished sessions:** pushed, task closed, checked live; then `hc kill` the session and remove the worktree.

## Mistakes seen

- Sending the user every session's report. They stop reading; send the board.
- Labelling the second-best option "Backup:". The user thought backup work was under way. Write "Or:".
- Asking a question in the project's shorthand, or by PR number alone. Under each ask, add a sub-bullet: what it is, who it affects, what happens on yes. Tell it as a two-line story with a person in it, then offer A or B. See [reply shape](../../docs/reply-shape.md).
- Raising an alarm before looking. A finding was treated as an emergency, with a blocking fix and emails planned, before anyone had read the data. It was mostly harmless and a small default setting was enough. Get the facts, then pick the simplest fix.
- Trusting "ready" on a database change. One merged with a deadlock that only an extra stress test found. For triggers, locks and caches, ask for a test with two things happening at once.
- Holding all work for a decision that only blocks the last step. Build behind an off switch and ask meanwhile.
- A watcher that treats "waiting on a subagent" as idle: three false alarms in the first hour.
