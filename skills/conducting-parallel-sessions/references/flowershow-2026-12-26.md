# Worked example: Flowershow backlog day, 2026-12-26

One conductor session and up to seven working sessions, from a backlog review at midday to five features and fixes merged by 16:50. Boards are as posted, shortened: rows about security work that was still open are left out.

## How it came about

The user asked for several features "all in parallel, coordinated by here". Within the hour: "I end up going flipping between 8 different sessions… what would you do to just have a good conductor?" The answer was one board, posted in the conductor's chat. Later the same day: "this overview is super useful for conductor sessions".

What the user said shaped the rest:

- **Pipeline:** every session goes plan → critique → build → adversarial review → PR and full tests, without stopping for an OK in between. The user can't take in many summaries.
- **Merging:** "yes in general", but "be cautious of merging anything that changes the db, especially in hard to reverse ways". That became the merge rule and the split between "then I merge" and "then you".
- **Other machines:** "I'm merging some work from another machine, so keep your eye out". The watcher now reports every move of `main`.

## Board 1, 15:42: the first one

Grouped by how far along each item is. Good for "where are we?", but the user has to look for their own part.

```
FLOWERSHOW BOARD  26 Dec 15:42      ● done   ◐ now   ○ to do

                          Plan  Build  Review  Tests  You
READY FOR YOU
  (nothing yet)

NEARLY THERE
  Custom 404 page          ●     ●      ●       ◐     ○   #1634
  Paste to publish         ●     ●      ●       ◐     ○   #1635

IN REVIEW
  Branch previews          ●     ●      ◐       ○     ○
  Domains from the CLI     ●     ●      ◐       ○     ○
  Last-updated date        ●     ●      ◐       ○     ○

BUILDING
  Premium payment link     ●     ◐      ○       ○     ○
  Cloudflare prototype     ●     ◐      ○       -     ○   report

NEEDS YOU
  1. GitHub permission for branch previews (I recommend yes)

STUCK
  (nothing)
```

## Board 2, 16:50: after the merge rule

The last column became "Merge", tests were split by who merges, and what had landed went on top.

```
FLOWERSHOW BOARD  26 Dec 16:50      ● done   ◐ now   ○ to do

                          Plan  Build  Review  Tests  Merge
MERGED TODAY
  Custom 404 page          ●     ●      ●       ●      ●   live, checked
  Paste to publish         ●     ●      ●       ●      ●   live, checked
  Deleted accounts fix     ●     ●      ●       ●      ●   live
  Image captions           ●     ●      ●       ●      ●   deploying

NEEDS YOU
  Last-updated date        ●     ●      ●       ●      ◐   #1642  database
  New skill + docs         ●     ●      ●       ●      ◐   A or B

IN FINAL TESTS, then I merge
  Domains from the CLI     ●     ●      ●       ◐      ○   #1640
  GitHub site from CLI     ●     ●      ●       ◐      ○   #1641

IN FINAL TESTS, then you
  Branch previews          ●     ●      ●       ◐      ○   #1644  database
  Payment link from CLI    ●     ●      ●       ◐      ○   #1643  billing

STARTED
  Database fix             ◐     ○      ○       ○      ○
  Cloudflare + Neon test   ◐     ○      ○       ○      ○
```

## What went under it

Two or three lines on what moved, then the ask in plain words:

> **Merge the last-updated date (#1642)?** I recommend yes: it only adds to the database and is easy to undo. It needs a small update after today's merges first, so I'd merge once it's green again.

And one between boards, when a session finished:

> I've merged the early-paste fix (#1647). It was reviewed and green, touches only the paste box, and changes no data. fs-paste will repeat its live check once the fix deploys, then I'll close that session.

## Text sent to every session

> You are one of six parallel sessions; stay in this worktree and on this branch, and leave other worktrees alone. Claim your bead and keep progress and results in its notes. The machine is shared: run targeted tests locally and let CI run the full suites. Decide small, reversible things yourself and note them. Stop only for decisions the user must make, with a recommendation. Finish with everything committed and pushed, and a short report: what is ready, PR links or preview URLs, and what the user must decide.

## A question that failed, and the version that worked

First try: "Can the agent publish its starter pages without asking first? This applies only when the folder was empty and nobody is logged in." Reply: "I don't know what you are asking exactly."

Second try: a person in an empty folder types "set up Flowershow". Should the agent **A** put the pages online at a temporary address and hand over the link, or **B** ask first? This time the reply asked for more context and the reasons for the recommendation. Lead with the story, then A or B, then the recommendation with its reasons, then the case for the other option.
