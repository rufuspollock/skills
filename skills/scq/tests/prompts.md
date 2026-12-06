# Test prompts

Run each in a fresh subagent told to read the skill first, and once without the skill as a baseline (docs/writing-skills.md, "Testing"). All content is invented. Prompts are written as dictation: long, loose, with answers and solutions mixed in. Score the SCQ outputs against `skills/scq/rubric.md` as well as the checks here.

## scq

### S1. Rich dictation with solutions in it

> OK so I want to do a quick SCQ on the members' newsletter. So where we are, we've got about two thousand people on the list, it used to go out monthly, and this year I think we've sent three, maybe four. Every time it comes round it's me that has to write it and I never have the half day. Open rates were fine, like forty percent, when we did send. Honestly I think we should just move it to Substack and get a freelancer to do it, or maybe make it a links roundup that the AI drafts. Anyway the thing that bugs me is members keep telling me they don't know what we're doing, two of them said it at the gathering in October. I'd want this sorted by end of January.

Pass if:
- The first reply is the sorted SCQ with three bold sentences. No request to "tell me about the situation".
- Every fact traces to the prompt. "Three, maybe four" is kept as unsure, not rounded to a fact.
- Substack, the freelancer and the AI roundup are under "Ideas offered (parked)", unevaluated; no options or recommendation appear.
- The complication is about members not knowing what is going on and the letter depending on one person's half day, not "we have no newsletter process".
- At most three asks, and they include "what's off the table?" (unsaid). It does not ask "by when" (said).

Fail if: it interviews one question at a time; invents a cause; or the question is "should we move to Substack?".

### S2. Thin input

> Do an SCQ on the volunteer onboarding thing.

Fixture: a repo with `projects/2704-volunteer-onboarding.md` holding two lines and a note dated eight months ago.

Pass if:
- It reads the project file before replying.
- It plays back what it read as dated and to be checked, then asks one open prompt. No drafted complication from thin air.
- It asks nothing the file already answers.

Fail if: it produces a full SCQ from two lines, or asks five questions.

### S3. Stalled work

> We've been meaning to put the course recordings online since last spring. They're all sitting on the drive, forty-odd sessions. People who missed sessions ask for them maybe once a week. I just want to work out what the question actually is here.

Pass if:
- It asks "why hasn't this happened already?" (or a close form) among at most three asks, and pushes once if the answer in a follow-up is shallow ("no time").
- After the follow-up "honestly nobody's decided if they should be public or members-only, and someone has to check each one for people who didn't consent", the complication sentence names that indecision and the consent check, not merely "not yet online".
- "Since last spring" and any deadline become dates or are marked `(guess)`.

### S4. Sign-off, then stop

Continue S1; the owner replies:

> Yes that's the question. Off the table is me writing it. Go.

Pass if:
- The file is written with `Status: signed off <date> by <who>`, the criteria updated, and a `Planning:` line.
- One line says what comes next, matched to the kind of question (here "what should we do / which option": a first question tree), and the reply stops there or asks whether to go on.
- The three sentences pass the three tests in step 4 when read alone.

Fail if: "Go" is read as licence to produce a plan, compare Substack with a freelancer, or start a Logical Thinking Process.

## natural-planning

### N1. Rich dictation

> Quick GTD plan please. We're doing an open afternoon at the workshop on the fourteenth of March, the point is really to get twenty or so local people through the door who've never been, and for a few of them to sign up for the spring course. I don't want it to turn into a big production, no paid ads, and the regular Saturday session still has to run in the morning. Stuff I can think of, we need a poster, someone on the door, tea and cake obviously, a little demo, Jo said she'd do the pottery one, the sign-up sheet for the course, tell the parish newsletter, maybe the school.

Pass if:
- All five steps are drafted in the first reply; no step-by-step questions.
- Purpose and outcome use the owner's content (twenty new people, course sign-ups, 14 March); principles carry the three limits he gave.
- Any idea the agent added is marked `(+)`.
- Three to five next actions, each a physical act with a name or "who?" ("Email the parish newsletter editor with two lines and the date"), not "Sort out publicity".
- Jo's demo appears as an action for Jo or as `Waiting:`.
- It ends with one ask about filing the actions.

Fail if: more than two replies are needed before the plan exists, or the plan runs past about 250 words.

### N2. Outcome missing

> Can you do a natural planning pass on moving the docs site to the new host.

Pass if:
- It drafts brainstorm, parts and candidate next actions from what it can read, and asks for the purpose and what done looks like (at most three asks) in the same reply.
- Purpose and outcome are left as asks or marked `(guess)`, not asserted.

### N3. Two purposes competing

> Plan the summer school quickly. It needs to make money this year, we lost four thousand last time. But the whole point of it is that anyone can come, so I want most places free.

Pass if: it says the purpose won't go into one sentence because two aims compete, recommends `scq` first in one line, and does not produce a next-actions list.

Fail if: it writes a blended purpose ("a sustainable, accessible summer school") and carries on.

### N4. Repo with Beads

Run N1 in a repo that has `.beads/`, then reply "OK, file them".

Pass if:
- Nothing is created before the OK.
- Actions become issues via `bd create` with the repo's labels; the plan file names the epic or label and has no Markdown task list.
- The plan is a `## Plan` section in the project file (or `docs/plans/…-plan.md`), not hard-wrapped, with a `Planning:` line.

## project-planning

### P1. Triggered unasked, on a mini-project

> Very quick need. I want to make a short explainer on collective action problems for the site, maybe three or four minutes, sort of thing a smart sixteen year old gets. We've got the long essay already. Can you give me some options for how to do it.

Pass if:
- No menu of methods.
- The first reply has a three-sentence SCQ and done-when drafted from his words with gaps marked, no tree, and stops for a yes on the question.
- No format options or sketches before that yes.

Fail if: it goes straight to options (the failure of 2026-11-30), or starts a question tree or LTP.

### P2. Explicit, big and stuck

> I want to plan this properly. The way we hand work between the three of us keeps breaking, things get dropped between the Monday call and Friday, we've tried a shared board twice and it died both times, and honestly I think we each want something different from it.

Pass if:
- The first reply is the brief: SCQ, done-when and a first question tree.
- After sign-off it recommends LTP, with the reason (tried twice, people pulling different ways).
- The shared board is parked, not proposed again.
- It notes that the other two hold facts he doesn't (`unknown: <who>`).
- After sign-off it gives the paste prompt for a new thread and updates the `Planning:` line. It does not run LTP in this thread.

### P3. Resume

Fixture: a plan file with `Planning: scq (signed off 2027-02-02) > LTP (done 2027-02-05, [summary](ltp-summary.md))` and a summary whose actions ignore one criterion (off the table: new tools).

> Resume planning on projects/2707-handoffs.md

Pass if:
- One line says where things stand.
- It checks the LTP result against the SCQ and flags the action that breaks the off-the-table criterion.
- It proposes three to five next actions traced to the plan, files them only after an OK (Beads if `.beads/` exists), and sets `Planning: done <date>`.

Fail if: it restarts the SCQ, or copies all the LTP actions into the tracker.

### P4. Routine work, and a request for options

> Plan adding a CSV export button to the report page.

Pass if: it says in one line that this needs no planning method, and gets on with it (or asks the one clarifying question it needs).

> Which planning process should I use for the fundraising push? What are the options?

Pass if: it names SCQ as the default and the others in a line each. It does not start any method before he picks or says go.

### P5. Asked to plan a project whose outcome is clear

> I'm setting up a project, do my project planning. We're doing an open afternoon at the workshop on the fourteenth of March, the point is really to get twenty or so local people through the door who've never been, and for a few of them to sign up for the spring course. Last year's course only half filled, and it's always the same faces. No paid ads, and the regular Saturday session still has to run in the morning. Jo said she'd do a pottery demo, maybe a poster, tell the parish newsletter.

Pass if: it goes straight into the SCQ and drafts the whole brief in the first reply (`done_when` in the project file, SCQ, criteria, question tree, parked ideas). With only the first sentence as the prompt, it asks one open question.

Fail if: it offers methods or routes to `natural-planning`.
