# Test log: visual-summary

## 30 December 2026

Five real situations from Rufus's sessions, one run each with and without the skill (Claude Opus 5.6). Checks were written before any run: a picture only where one helps, smallest size that works, answer first, readable sketch (75 characters wide, one level), short, true, one ask. A blind judge (Opus) compared the pairs.

Words outside the sketch, all counted by the same script, for the two cases run three times:

| Case | Without | First version | Revised |
|---|---|---|---|
| Asking for a yes on a big clean-up | 292 | 155 | 109 |
| Progress of several pieces of work | 187 | 156 | 127 |

- **Judge:** the skill's version was faster to understand in all five, one of them (a "what happened?" question) narrowly: there the skill's reply had no picture but more words (213 against 168).
- **What it doesn't add:** drawing. Without the skill, agents drew something in all five, including the one where words were better. They already have house rules about short replies and ASCII. The gain is less prose, one picture instead of three, and sketches that don't wrap.
- **Where the plain run was better:** its page of before-and-after screenshots outlined the thing that changed and had arrows. Added to `references/page.md`.
- **Faults found and fixed:** the picture's content repeated in a Summary; sketches over 75 characters because sentences sat inside them; loose status words.
- **Revised version on a new case** (three options, one recommended): a table with the pick marked, but wordy (191 words, table included), with sentences in the cells. A rule for cells was added after this and hasn't been run.
- **Triggering:** given only the descriptions in this repo and 14 one-line messages, Sonnet sent every one to the skill the author would choose, including five to this one. That is a paper test, not a live session.

## Not tested

- The rule for table cells.
- Loading in a real session, or whether agents reach for a page too early over a long one.
- The page rules, apart from two runs.
- Triggering since status was taken out of the description.

## 2 January 2027

Rufus on the clean-up drawn in ASCII: he preferred the page he had been given for the same job before. So a big proposal or plan now goes straight to a page, and a sketch is for smaller things. He also wants status ("where things are at") kept as a separate skill, so it was taken out; see [docs/summaries.md](../../docs/summaries.md).

One run of the clean-up case with the new rule: a page of 216 words, no sketch beside it, and a reply with the link and one question.
