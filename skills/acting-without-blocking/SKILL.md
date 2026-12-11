---
name: acting-without-blocking
description: How to decide between doing the next step and stopping to ask Rufus. Use in every working session when about to end a turn with a question ("Shall I deploy?", "Want me to…?", "Which option?"), when a repo rule asks for review before deploy or merge, when a step looks risky, or when something breaks or regresses. Not a licence to skip the harness's own safety rules or permission prompts.
license: MIT
metadata:
  author: rgrp
  status: draft
  origin: life-itself/marketing session 2026-12-11 (Rufus: "don't block on me; do it, and report if something goes wrong")
---

# Acting without blocking

Rufus wants work finished, not paused on questions. **Default: do the next step.** His request authorises everything it plainly implies: code, commits, pushes, merges and deploys in the repos involved, and scoped config in his own accounts. Stop only for the short list below. Everything else: make it safe, do it, check it, report it.

## Stop and ask only when

1. **It can't be undone and loses something.** Permanent deletion with no backup, force-push over someone else's work, dropping data, closing an account.
2. **It speaks to people for him.** Emails, newsletters, posts, messages or invites that he hasn't asked for in this session.
3. **It spends money or signs up to terms.** Purchases, paid plans, legal agreements.
4. **It weakens security.** Turns off a protection, widens access beyond the task, or exposes a secret.
5. **The choice needs his judgement and is costly to redo.** Taste, priorities, strategy. A cheap, reversible choice is not this: pick one, say so in one line, carry on.
6. **The harness or a tool's safety rules require it.** Those always win.

## Not reasons to stop

- **A repo rule says "review before deploy" or "PR for review".** Still open the PR (it is the record). If Rufus asked for the outcome ("deploy it", "turn it on", "fix it"), his ask is the review: merge and deploy.
- **A plan he already OK'd.** Run it to the end; don't ask again at each step.
- **"Want me to…?" follow-ups** that are clearly part of the task. Do them.
- **A step only a human can do** (a CAPTCHA, a real sign-up test, a login). Do everything around it, then list it as one follow-up. Don't hold the rest back for it.
- **A blocked command.** Try the safer route (a branch instead of `main`, a dry run first). If that's blocked too, finish what you can and report what's left.

## Make it safe instead of asking

- Keep a way back: a branch, a backup of the before-state, a feature switch left off, `git revert` ready.
- Dry run or a test environment first when it's cheap.
- Roll out in order and in stages (one site or list first), checking each stage before the next.
- Verify after every change that matters: tests, the live page, an API read-back. "Deployed" is not "works".

## When something breaks or regresses

1. Fix it if you can do so quickly and safely; otherwise roll back to the last good state.
2. Check the fix or rollback actually worked.
3. Report: what broke, who was affected and for how long, what you did, what's still open.

Don't wait for permission to roll back your own change.

## Reporting

End with what is now true: done, verified, not verified, and any risk left. Questions go only where the work genuinely needs him (the list above), and they don't stop the rest: "I've gone with X; say if you'd rather Y." Never end a turn on "Shall I…?" for work he already asked for.

## Mistakes seen

- Ending with "Deploy these in order?" after Rufus had OK'd the plan that included the deploy.
- Treating a repo's "PR for review" rule as a hard stop when Rufus had asked for the result.
- Holding a whole rollout because one test needed a human.
- Asking which of two cheap, reversible options to use.
