---
name: scq
description: Framing a problem or piece of work as a situation, complication and question (SCQ), distilled to three sentences, with an optional first question tree (issue tree). Use when someone asks for an SCQ, says "frame this", "define the problem", "what's the question here?", "what are we actually trying to answer?", or asks for a question tree or issue tree; or when `project-planning` routes here. Not for turning a clear outcome into actions (natural-planning), and not a full Logical Thinking Process.
license: MIT
metadata:
  author: rgrp
  status: draft
  origin: https://reasoncommons.com/question-trees
---

# SCQ: situation, complication, question

Agree what is being asked before anyone works on the answer. The output is three sentences the owner signs off, with the facts behind them, in two or three replies.

## Rules

- **The owner is the only source.** Sort, cut and tighten what they said and what you read. Never add a fact, problem or cause of your own; mark anything inferred `(guess)`, and keep guesses few. Only the question's wording is yours to propose.
- **Draft from what you have; ask only for gaps.** If they, or the files, give you at least one fact and one thing that isn't working, even in two sentences, reply with the sorted SCQ at once, gaps marked. Only with less than that, ask once, openly: "Tell me about the situation and what isn't working. Talk as long as you like." Then draft. At most three asks per reply, numbered, the one most likely to change the question first.
- **Read, then check.** Read the project file, task and linked notes first; never ask what you can read. Docs go stale: play back what you read as "I read X (dated Y): still true?".
- **No answers yet.** Solutions the owner floats go under "Ideas offered (parked)", unevaluated. One they have already decided is a fact: it goes in the situation, and the question may name it. No options, sketches or plans until the question is signed off: the SCQ is the play-back.

## Steps

Do steps 1–4 in the first reply, three sentences included. Gaps become asks, not a reason to wait.

1. **Sort** into bullets, one claim each.
   - Situation: facts the owner and a sceptical colleague would both accept, and only those the complication needs. A fact the owner doesn't know is `unknown: <who would know>`.
   - Complication: what changed or is in the way. A tension or a cost, not a missing feature: "we have no dashboard" is a solution in disguise; "we can't tell whether anyone visits" is a complication.
2. **Close the gaps** not already answered:
   - Evidence: a concrete case where it bit. If thin, say so; "is this real?" becomes the first open question.
   - Stalled work: "Why hasn't this happened already?" Push past the first answer to the blocker or indecision underneath; that is usually the real complication.
   - Criteria: by when, for whom, effort or cost, what's off the table. Propose values as `(guess)`; always ask "what's off the table?" if unsaid. "Now" and "soon" become dates.
3. **Propose one question** that follows from the complication, presumes no answer still undecided, and whose answer tells the owner what to do or decide next. Two questions are usually one in disguise ("why are sales flat, and what should we do?" is "what should we do about flat sales?"); if not, propose the one that matters most and say so. The other, and sub-questions that came up, go under Open questions.
4. **Distil, last.** Write one bold sentence at the top of each section (two for the complication if needed), in words a newcomer could follow. Read the three together and test:
   - Would a reader nod at the situation without checking anything?
   - Does the complication answer "so what?" and raise the question at once?
   - Is it one question, and would you know an answer if you saw one?

   If a test fails, the bullets or the question are wrong, not the wording: go back. These three sentences are the SCQ: they get signed off, and they open whatever follows (the task, the brief, the next method).
5. **Critique, write the file and sign off.** First have a fresh subagent on a strong model critique the draft against [rubric.md](rubric.md), giving it the owner's own words; fix what holds up, and say in one line what changed. No subagents available: self-check and say so. Then show the three sentences and the criteria in chat and ask: "Is this the question? Anything to change?" Record the yes (date, who).
6. **Say what comes next** in one line, from the kind of question. Then stop, unless asked to go on. (Running inside `project-planning`? It adds done-when and a first tree to the same sign-off, and its step 3 replaces this one.)

| The question | Next |
|---|---|
| How do we carry out X? (what to do is settled) | `natural-planning` |
| What should we do? Which option? Is this the right fix? Why did it happen? | a first question tree: read [question-tree.md](question-tree.md) |
| A goal that matters and has stayed stuck | Logical Thinking Process in a new thread (see `project-planning`) |

## File

A `## SCQ` section in the file that already has this work's `Planning:` line (search for it); else its project file; else `docs/plans/YYYY-MM-DD-<topic>.md`. Outside a repo, chat only. Resume an existing SCQ, never overwrite it. Situation, Complication and Question are headings one level below their parent; bulky support goes in an `## Appendix`; never hard-wrap. Before showing, self-check against [rubric.md](rubric.md).

```md
Planning: scq (signed off 2027-03-02) > question tree (next)

## SCQ

Status: signed off 2027-03-02 by Ana

### Situation
**The repair café runs one Saturday a month in the town library, with twelve volunteer fixers.**
- Visitors have grown from about 30 to about 80 a session in two years (sign-in sheets).
- The library gives the room free, 10:00 to 13:00. Longer hours: unknown: the librarian would know.

### Complication
**About a third of visitors now leave without being seen, and fixers are quitting because sessions are too stressful.**
- Counted at the last three sessions: 24, 27 and 31 left unseen.
- Two of the original fourteen fixers left this winter; both said it was the stress.
- Not fixed yet because the team is split between limiting numbers and adding capacity (Ana).

### Question
**What should we do about having more visitors than our fixers can handle?**

Criteria:
- By when: in place for the September 2027 session.
- For whom: visitors with something to mend, and the fixers.
- Effort: volunteer time only, no budget (guess).
- Off the table: charging visitors.

Open questions:
- Which repairs take longest? — open
- Would fixers accept booked slots? — open

## Ideas offered (parked)
- A second monthly session.
```

The `Planning:` line above the section records what is done and what is next, so a later session can resume.
