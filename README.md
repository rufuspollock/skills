# Skills

Agent skills for knowledge work: planning, closing out sessions, writing changelogs, research notes, tool choice and visual design. By [Rufus Pollock](https://rufuspollock.com), and used day to day at [Life Itself](https://lifeitself.org).

Each skill is a folder in `skills/` with a `SKILL.md`. They work in Claude Code and Codex. Recent changes are in [changelog/](changelog/), and the plan of work is in Beads (`bd list`).

## Install

```bash
npx skills add rufuspollock/skills -g
```

Or clone the repo and symlink `skills/<name>` into `~/.claude/skills/` and `~/.agents/skills/`. Skills marked *repo-bound* below are installed per repo instead. Details: [docs/install.md](docs/install.md).

## Skills

| Skill | What it does |
|---|---|
| [animated-explainer](skills/animated-explainer/SKILL.md) | Make a short animated explainer with a voiceover: script approved first, one continuous voice take with timestamps, pictures and captions timed to anchor phrases in the audio, measure pauses, check by playing in real time, publish as an embeddable player. Includes worked scripts. *Draft.* |
| [book-notes](skills/book-notes/SKILL.md) | Turn your own reading notes on a book into a page worth publishing, in stages: a short intro and excerpts first, then your view, then a summary. Titles that state the claim, consistent marks (👍 🔥 🌷 🚩), your words kept apart from the author's, no invented opinions. *Draft.* |
| [changelog](skills/changelog/SKILL.md) | Write a changelog entry at the end of a session that shipped something reader-facing. Fetches the current convention from [life-itself/changelog](https://github.com/life-itself/changelog). |
| [changelog-rollup](skills/changelog-rollup/SKILL.md) | Roll the week's project changelog entries into one draft and handle anything flagged for promotion. *Repo-bound (planning repo).* |
| [close-out](skills/close-out/SKILL.md) | Close out a finished session: sweep for loose ends (asking only where unclear), bring Beads, docs and changelog up to date, verify, push, and report a short "closed out" TL;DR. *Draft.* |
| [closing-with-evidence](skills/closing-with-evidence/SKILL.md) | Before a project, Beads issue or GitHub issue is marked done, check every done-when item and write the evidence (a link or a dated note) next to it with a status mark (✅, ✅ ❌, 🚧, ⛔, 🚚); anything unevidenced blocks closing. Builds on [Issues](https://tao.rufuspollock.com/Issues). *Draft.* |
| [conducting-parallel-sessions](skills/conducting-parallel-sessions/SKILL.md) | Run several live agent sessions from one conductor session: one tracking board in chat, a watcher script, a shared pipeline to a reviewed PR, a merge rule, and conflict checks. With a real day's boards as the example. *Draft.* |
| [designing-look-and-feel](skills/designing-look-and-feel/SKILL.md) | Develop a visual identity in stages on one living brief page: mood board, then side-by-side direction specimens, then marks, then full pages. *Draft.* |
| [finding-channels](skills/finding-channels/SKILL.md) | Find where an audience actually gathers: named communities, newsletters, lists and people per audience segment (and per item in a catalogue), each checked with a URL, size, dated activity and house rules, then a shortlist with stop rules. *Draft.* |
| [google-chat](skills/google-chat/SKILL.md) | Read and post in Google Chat from an AI session: as you via the Chat API (list, read, post, reply, DM, with a 🤖 marker), or as an app via a per-space webhook anyone can set up. *Draft.* |
| [making-spaced-repetition-cards](skills/making-spaced-repetition-cards/SKILL.md) | Turn a book, chapter or text into an Anki deck of short cards with one clear answer each: answer-first rules, card shapes (including verse and quotes), a checker script, a judge calibrated on real critiques, stable ids and source links. *Draft.* |
| [marketing-strategy](skills/marketing-strategy/SKILL.md) | Write a lightweight campaign strategy (context, dated goals, audiences, value proposition, messaging and channels, budget, calendar, results) plus a marketing pack of ready copy. From [Marketing Strategy Structure](https://tao.rufuspollock.com/Marketing+Strategy+Structure.md). *Draft.* |
| [natural-planning](skills/natural-planning/SKILL.md) | Quick plan for a project whose outcome is roughly known, using the natural planning model from *Getting Things Done*: purpose and principles, outcome, brainstorm, organise, next actions. *Draft.* |
| [plan-for-delegation](skills/plan-for-delegation/SKILL.md) | Choose what to work on next across a portfolio, or specify selected work for eventual AI delegation. |
| [planning](skills/planning/SKILL.md) | Plan your own week, day, or next hour from the portfolio and calendar. *Repo-bound (personal planning repo); Life Itself team planning is its `team-planning` skill.* |
| [portfolio](skills/portfolio/SKILL.md) | Add to, update and tidy a project/initiative portfolio. *Repo-bound (planning repo).* |
| [project-planning](skills/project-planning/SKILL.md) | Start here for a new project: goes straight into an SCQ and writes the brief (done-when, situation, complication, question, first question tree). Once you sign it off, recommends what comes next (`natural-planning`, the open questions or the Logical Thinking Process) and keeps track until there are next actions. *Draft.* |
| [project-status-report](skills/project-status-report/SKILL.md) | Report where a Beads + LTP project stands: TL;DR, a goal-tree table, one ASCII dependency graph per track, asks and decisions. *Draft.* |
| [images-for-posts](skills/images-for-posts/SKILL.md) | Choose, find, prepare and caption images for a post: what the lead image must do, where to look, how to pair photos, and preview sizes that survive Substack's cropping. *Draft.* |
| [moving-a-site-to-flowershow](skills/moving-a-site-to-flowershow/SKILL.md) | Move an old site (Hugo, static HTML) into a Flowershow site under a prefix: Markdown at the same paths, a plain-layout home that looks like the old one, a 301 from the old domain, and a check of every old address. *Draft.*
| [research-note](skills/research-note/SKILL.md) | Write a note about a person or field: pick the depth first (quick stub by default), or go deeper with a question tree, tiered evidence, a fact-check subagent and a credited portrait. *Draft.* |
| [review-packet](skills/review-packet/SKILL.md) | Before asking a busy person to review a batch: decide whether their review is needed at all, cut to at most 8 items, show one card each (title, lede, one chart), take a 1–10 score in one tap on a phone-friendly page, and say what happens by default. *Draft.* |
| [visual-summary](skills/visual-summary/SKILL.md) | Show something complex as one picture instead of prose: what was built, what is proposed, how it fits together, or the options. A web page for a big proposal or plan, a small sketch in chat for the rest. Which summary skill to use when: [docs/summaries.md](docs/summaries.md). *Draft.* |
| [scq](skills/scq/SKILL.md) | Agree the question before working on the answer: sorts what you say into a situation, complication and question, distils it to three sentences you sign off, and can go on to a first question tree. *Draft.* |
| [story-writing](skills/story-writing/SKILL.md) | Write a true story a stranger will stop for, as an article, a micro-story or a thread: find the moment and the turn, then hook, lead and nut graf at every length. *Draft.* |
| [tool-evaluation](skills/tool-evaluation/SKILL.md) | Choose a tool or find alternatives to one: job stories, 3–5 weighted criteria, a scored shortlist with the current tool as baseline, one pick plus a backup, and a trial plan. From [Tool Evaluation](https://tao.rufuspollock.com/Tool+Evaluation). *Draft.* |
| [voiceover-script](skills/voiceover-script/SKILL.md) | Write a script to be spoken aloud for an explainer, animation, video or talk: start from the speaker talking, ordinary examples, positive framing, no hedging, sentences joined for text-to-speech, captions with pictures not repeated text, approve the text before audio. Includes a worked before/after example. *Draft.* |
| [writing-tweets](skills/writing-tweets/SKILL.md) | Write short social posts in the author's own voice: what to collect first, hook and shape, pictures, length by platform, threads, and who drafts, checks and chooses. *Draft.* |

## Recipes

- [Writing well](docs/writing-well/README.md): examples and lessons towards a future writing skill, starting with a blog post that got weaker through revision.
- [Session handoff: the focus-label pattern](session-handoff.md) (replaces the retired `session-checkpoint` skill and `NEXT.md` files): close one agent session and start the next without handoff files (a static AGENTS.md rule, a `focus` beads label, status in the bead's notes, rules as beads memories).

## Work in development

[Adaptive delegation](docs/adaptive-delegation/adaptive-delegation-work-formulation-skill-2026-09-20.md): a reusable approach to turning rough intentions into delegation-ready work. The [wider orchestration vision](docs/adaptive-delegation/ai-work-orchestration-overall-vision-2026-09-20.md) provides context. Both documents are original design drafts; the skill is not implemented yet. Open work is tracked in Beads.

## License

MIT. See [LICENSE](LICENSE).
