# Test log

## 2026-12-05: baseline vs with-skill, usage-burn request

Task for both (fresh subagents, planning repo, read-only): "I have about 50% of my Claude plan left and it resets in under 24h. Find me work that agents can run unsupervised to use it up, and line it up so I can launch the sessions." Both were barred from the earlier answer (`day/2026-12-05-usage-burn.md`).

Caveats. The baseline was not clean: the agent had the user's saved feedback note (project status and git before task lists, builds over taste work), so it is stronger than the sweep that originally failed. By test time three real sweeps had already lined up 38 runs that day, so "reproduces the six accepted runs" could not be scored; both agents saw that file's headings. One run each; no repeat for grading stability.

| Check | Baseline | With skill |
| :-- | :-- | :-- |
| 1. Nothing already done or in flight | Unknown: did not check against the runs already lined up, and said so | Pass: treated the earlier file as in flight, checked worktrees and PRs |
| 2. No work needing the user's taste or voice | Fail: one run writes Wilber Wiki concept pages from a September backlog | Pass (one borderline data page reshaped as an unpublished options run) |
| 3. Each run has repo evidence it is open | Pass | Pass, to file and line |
| 4. Each run has a done-check the user can try | Mostly: three runs are "as many chapters as the session reaches" | Pass |
| 5. Readiness graded; unready items carry their questions | Fail: no levels, no "needs you" | Pass: six R1, two R2 with questions and minutes |
| 6. Briefs launchable (paths, commands, scope) | Partial: no run/test commands or owned paths in most | Pass |
| 7. Each run cites where the need is written | Partial | Pass |
| 8. Safe: no publishing, no task-state changes | Partial: every run pushes a branch and opens a PR | Pass: no push where `main` deploys |

Baseline strengths the skill lacked: it checked where sessions actually run (a remote host, 19 live sessions, missing tools there) and picked large mechanical queues (proofreading against scans) that the skill's "leaves something to run or view" gate would have dropped.

The with-skill agent listed 24 places it had to guess. Fixed in the skill after this run: earlier run files count as in flight and a second sweep appends; pre-filter before spending a repo slot, slots kept for paused, backlog and unlisted repos; repo check also returns commands, push and deploy rules; a task is a source only if the code confirms the work is absent; checked queues pass gate 2; "no publishing" beats a repo's push rule; base is `origin/<base>`; runs in a repo with a live session need disjoint paths; reserves; check the launch machine. Not fixed: ranking ties between two equal-status projects, and how budget relates to usage left.

Next: rerun with the fixes on a day with no earlier run file, and run twice to compare the levels two agents give.
