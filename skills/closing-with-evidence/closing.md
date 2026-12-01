# Closing, per tracker

Read when closing an item whose done-when items are all `done`, `wontfix` or `moved`, or when writing evidence into a Beads or GitHub issue. The same outcome words apply everywhere, from Rufus's Tao [Issues](https://tao.rufuspollock.com/Issues) page: `FIXED` (delivered), `WONTFIX`, `DUPLICATE`, `INVALID` (closed without delivering), each followed by a short why with links.

## Project records (portfolio repos)

Front matter, per the [portfolio data model](../portfolio/data-model.md) (a repo's own `docs/data-model.md` overrides it):

```yaml
status: done
completed: 2026-12-03
resolution: fixed
status_notes:
  - "2026-12-03 — Closed: all done-when items evidenced (see done_when). Mon 30 Nov and Thu 3 Dec runs on time (Rufus and Claude)."
```

- Not delivered: `status: dropped` with `resolution: wontfix`, or `superseded` with `superseded_by`; the status note says why. Done-when evidence is still useful for what *was* delivered.
- Archive: move the file (and its same-name folder) to `projects/archive/` only if the repo already has that folder or its AGENTS.md says so. Otherwise it stays in `projects/`.
- Open beads for the project (`bd list --label=project:<slug> --status=open`, or the `beads:` list in front matter): close the done ones with evidence, move the rest to a follow-up, or ask.
- Commit with a message that says what was checked, e.g. `2628 Zoom: closed, evidence per done_when item`.

Partial example, left open: farm fruit trees (life-itself/ops-france, `projects/2608-fruit-tree-planting.md`, commit `c39de9b`): two items partly shown (purchase noted from Rufus, no receipt or list linked), two not started. It predates the front-matter format: its evidence is in a body list.

## Beads

```bash
bd close ops-an4 -r "FIXED. Scheduled runs on time: https://github.com/life-itself/ops/actions/runs/<id> (Mon 30 Nov), <id> (Thu 3 Dec)."
```

- `-r` takes the outcome word and the links. For long evidence use `--reason-file`.
- Not delivered: `-r "WONTFIX. <why>"` or `"DUPLICATE. <other id>"`.
- An epic closes only when its own acceptance is evidenced, not just because all children closed.
- If the evidence lives in a project record, link that record rather than repeating it.

## GitHub issues

1. Edit the description: tick each `## Acceptance` item and add bold evidence after it, so the state is readable without the thread:

   ```markdown
   * [x] FAQ section at the end of the Onboarding Guide **✅2026-12-03 [FAQ](https://…/onboarding#faq), commit abc1234**
   ```

2. Close with a comment that starts with the outcome word:

   ```bash
   gh issue close 346 --repo life-itself/ops --comment "FIXED. Archive automation live and verified: <run link>, <Drive folder>. Tracked from here in projects/2628-zoom-recordings.md."
   ```

   If you ticked items earlier without closing, the Tao also asks for a short comment per completed task so watchers are notified; the closing comment covers the rest.

   For WONTFIX, DUPLICATE or INVALID also add the matching label and use `--reason "not planned"` (or `duplicate`).
3. Closed by a merged PR with `Fixes #n`: no extra comment needed if the PR links the evidence.

Who closes: in Rufus's own and Life Itself repos, close project records and beads yourself once every item is `done`, `wontfix` or `moved`. GitHub comments notify people, so post them only when the user asked you to close that issue; in repos you don't own, or with outside participants, ask first.
