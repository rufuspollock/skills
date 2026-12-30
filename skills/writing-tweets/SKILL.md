---
name: writing-tweets
description: Short social posts in the author's own voice. Use when asked to write, draft, tighten or judge a tweet, thread or post for X (Twitter), Bluesky, LinkedIn, Mastodon or Instagram - "write me a tweet about X", "tweet this", "turn this into a thread", "launch copy for social", "a post to announce it" - or when a draft comes back as too wordy, too academic or too flat. Not for choosing where to post (finding-channels), making the picture (images-for-posts), or emails and newsletters.
license: MIT
metadata:
  author: rgrp
  status: draft
  origin: Two sessions, Dec 2026 - a rejected and rewritten thread on AI progress, and a blind three-model test on launch posts for a novel
---

# Writing tweets

People on X say one thing, clearly, with elbows. A post that weighs both sides reads like coursework.

## Collect before drafting

In our test the brief mattered more than the model. Pass all of this to whoever drafts:

- **The author's own best sentence** about the thing, if they have said one. Use it nearly word for word: it has beaten what the models wrote.
- **The one claim**, in a sentence. Two claims is two posts.
- **The link** and **the picture** (a file, or what to make).
- **Facts** with sources, and **hard rules** (what must not be said). If the piece is more than a few days old, check whether the news has moved on.
- **3–5 of the author's own posts**, and their voice profile if one exists (e.g. from the `soundlikeme` skill). Take spelling from their recent writing, not the profile.
- Their feedback on earlier drafts.

## Shape

Title, lead and nut graf, in miniature:

1. **Hook:** the strongest fact, a bind or a scene. It opens on the world or the reader, or on why the author did it if that reason is the hook.
2. **The point:** what it means, taking a side.
3. **One line of admin, last, as a fragment**, then the link: "Chapter 1, free:".

Short lines with breaks, not a block. One concrete detail beats a summary. Give the reader something to argue with or recognise. Show the surprise, don't label it.

Before:

> Is AI progress speeding up? / I built a wiki page to pull the evidence together: what's solid, what's likely and what's disputed.

After:

> What #AI can do now doubles every 3–4 months. / Before 2024 it took 8. / It's not slowing down. It hit the gas. All the evidence, on one page 👇 [link]

## Pictures

Attach one wherever you can. Text and image are one thing: the picture carries part of the point, so the text need not repeat it. Name the file for each post, and export SVGs to PNG. A single post with a link still gets a picture. In a thread, the closing link post gets none, so the link's preview card shows. To make the image: `images-for-posts`.

## Length

- **X:** 280 characters, even on a paid account; any link counts as 23. **Bluesky:** 300. Aim well under.
- **LinkedIn:** only the first two lines show before "see more", so the hook must fit there.
- **Instagram:** the image is the post; caption links don't click.

Count, don't guess. Limits change: if unsure, check the platform's help page.

## Threads

Offer the single post first. In a thread, each post makes one point and stands alone; the strongest goes first.

## Sharing a quote or a picture (card, chart, screenshot)

From the LeafDesk quote-card post (2026-12-30), which took four rounds:

- **The text never says what the picture says.** "A passage… and my doubt about it" describes the card; the reader can see the card. Say the thing the passage claims, as a hook: "How violent were people before there were states? Acemoglu and Robinson say: read the skeletons."
- **A hook question, then the claim in a few words**, beats "I've been reading X and this passage stopped me" (filler that sounds made by AI).
- **The author's own comment on the card stays on the card.** Don't repeat a doubt or caveat in the post ("I'm not sure it fits current evidence").
- **One closing line of credit is fine**: "Made with LeafDesk, the reader I'm building."
- **Link in a reply, not the first post**: a second post with a one-line blurb (from the site's own description) and the link, no picture, so the preview shows.
- **Instagram**: the portrait image (4:5, 1080×1350, JPEG) and the same text as the first post, no link.
- **Rufus's personal posts go through Zernio** (`ZERNIO_RUFUS_API_KEY`, API at https://zernio.com/api/v1: `media/presign`, then `posts` with `platformSpecificData.threadItems` for an X thread). Not Riverside, which is Life Itself's.
- **Post the real picture, the one the author made**: for LeafDesk, a card copied from the app off their own highlight (the long quote cut with "…", their note). Never a design-harness or sample render with a shorter quote. Show the exact image file in the approval ask.
- **Ship fast**: give 2–3 short options at once, take the pick, post. Don't spend rounds on drafts.

## Honest, not hedged

Sharp is not false. Take the side the evidence supports. Keep doubts out of the post and give them to the author under **If someone pushes back**: each claim, its source, its weak spot.

## Who drafts, who judges

- **Plan:** Fable or Opus, if the post needs one: the claim, the facts, the angle.
- **Draft:** Sonnet, 3–5 options from the full brief, each on a different angle. Then a cut pass: remove words, add none.
- **Check:** another model checks the gates below, and nothing else.
- **Choose:** the author. AI judges have twice misjudged this author's taste, so never drop an option, or recommend one, on an AI score alone.

Show the options unlabelled and say who wrote each only after the author picks. Copy text and label from the drafter's file by script, not by hand. The evidence on models is thin: see `test-log.md`.

## Judging

Gates first, pass or fail: **true** (every claim sourced), **fits** (counted), **no banned content**.

Then questions for the author's own choice, not for an AI score:

- **Voice:** would followers believe the author wrote it?
- **Quick:** is the point in the first line?
- **Simple:** one idea, plain words, no clause to re-read?
- **Compelling:** would a stranger stop, argue or click?

## Output

Options side by side. For each post: text, character count, image file. Then the pushback list. Never post without the author's yes.

## Common mistakes

- Opening on the bare announcement ("I've written…", "I built…"). "I wrote a novel because…" works: the reason is the hook.
- A seminar question as the hook, or weighing both sides.
- The strongest fact buried mid-sentence.
- A plot summary where one detail would do.
- Sentences lifted from the essay, or opening with a concession ("Nobody was hurt, but…").
- Two closing lines. Stop at the first.
- Two lines of admin (free, daily, five minutes, where).
- Drafting with no sample of the author's posts.

Rufus's taste, not rules: a topic hashtag in the sentence (#AI), 👇 before the link.
