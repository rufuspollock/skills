---
name: book-notes
description: Use when turning someone's own reading notes on a book, paper or long essay into a page for their site ("publish my notes on X", "clean up my notes on this book", "make a book notes page"), when adding a summary or "my view" to a notes page already online, or when tidying raw book notes (placeholder headings, emoji and hashtag marks). Not for a page about a person, thinker or field (use research-note), an original argued essay, or a book the person has not read.
license: MIT
metadata:
  author: rgrp
  status: draft
  origin: distilled 2026-12 from Rufus Pollock's published book notes on lifeitself.org and rufuspollock.com
---

# Book notes

Turn raw reading notes into a page worth reading. This is a pattern, not a template; [examples.md](examples.md) lists good pages and what each does best. Look at one or two before a first draft.

"The reader" below is the person whose notes they are. The site's own rules (filenames, titles, tags, how drafts stay offline) are in its `AGENTS.md` and any conventions doc that links to. Read them first. If the site already has a page or stub for the book, update that file and keep its name and `created` date. If the site gives no rule for hiding drafts, on Flowershow add `publish: false`.

## Publish in stages

A page can go up early and grow. The sections are independent: add each when the notes support it, never by filling in from your own knowledge of the book.

1. **Notes:** a short intro paragraph, then excerpts and commentary. If the reader is partway through, say so in one plain line.
2. **Plus their view:** a "My comments" section above the excerpts.
3. **Plus a summary,** with the intro rewritten as a verdict.

Early means short, not messy: tidy up at every stage.

## The full shape

1. **Opening.** What they made of the book, its most interesting claim, a reservation if they had one, why it matters to them.
2. **Summary.** The argument in a handful of claims. Skip it for a story, or if the headings already carry the argument.
3. **My comments.** Agreements, objections, links to their other work.
4. **Excerpts and commentary.** In book order, or by theme if the notes are. Per section: a heading that states the claim (chapter headings above are fine), the reader's reaction if there is one, then the quote.
5. **Related pages** that are already live.

One section, from raw note to page:

```markdown
### xxxx
"The key to the nexus between grains and states lies, I believe, in the fact that..."
Note: 👍 so calorific efficiency cannot be the answer. ++state
```

```markdown
### Grain makes states because it is easy to tax

👍 So calorific efficiency cannot be the answer.

> The key to the nexus between grains and states lies, I believe, in the fact that [...]
```

## From notes to page

1. **Sort every line** into the author's words, the reader's, or unclear. Notes often lose their quote marks: polished prose is probably the author's.
2. **Keep the reader's phrases and hedges** ("maybe", "a bit", "at least"). Fix typos, expand shorthand, make sentences. Explain or link a term a stranger wouldn't know.
3. **Don't invent** opinions, experiences or a verdict. If the notes have none, open on the book's claim. You may summarise passages in the notes, attributed to the author.
4. **Prefer leaving a guess out to asking about it.** Use `**[Confirm: …]**` only when the page can't work without an answer, and say accurately what the notes do say. Never publish with one left in.
5. **Say whose claim it is.** "Scott argues…" for the author, "I" for the reader. A flat line in the summary or comments reads as the reader's own view.
6. **Give every section a real title.** Replace placeholders ("XXX", "sss", "...", empty `###`) with a short one stating the passage's claim: "Grain makes states because it is easy to tax", not "Grain and states". Match its certainty ("may be why…"). Keep titles the reader wrote, trimmed if long; if one overstates the passage, correct it and tell them.
7. **Keep each comment with the passage it was written about.** Moving it to a similar quote changes what it means.
8. **Choose excerpts** the reader reacted to, or that carry a step of the argument. The quote must show what its heading says. Keep every substantive line the reader wrote, including blunt or funny ones; cut quotes, not comments.
9. **Copy quotes by machine, not by retyping.** Mark cuts with `[...]`, and never cut the author's own qualification ("one likely explanation…").
10. **Tidy up.** Remove private lines, notes to self, links into a private notebook and dictation errors. Check facts and numbers in the reader's lines against the quoted passage. Fix clear slips and list them; if the notes contradict themselves, add a `[Confirm]`.

## Marks

Readers mark passages with emojis, `+1`s and hashtags. Use the site's own list if it has one (Rufus: `kmojis.md`, "Reading marks"). Otherwise:

| Mark | Meaning | Also written as |
|---|---|---|
| 👍 | I agree (👍👍 strongly) | +1, 👏 |
| 🔥 | Important (🔥🔥 key passage) | ++1, "key passage" |
| 🌷 | Beautifully put | |
| 🚩 | I doubt this, or think it's wrong | `!!`, ❌ |
| ❓ | Not sure, or needs checking | ??, 🧐 |
| ➰ | Aside | `#aside` |

- Put the mark at the start of the comment and keep it on the page. A bare mark is fine; don't make up words to go with it.
- Map a mark only when the line makes its meaning clear; otherwise leave it on the page and ask. ❗ is the usual trap: on a doubtful claim it means 🚩, on a point that matters it means 🔥.
- `++word`, `+word` and `#word` are topic tags for finding things in the notebook. Link the page if it exists, otherwise drop them. Act on or drop `#todo` tags.

## Telling the voices apart

The author is always in a `>` blockquote. Above the excerpts say, for example: "The quotes are Scott's. The headings are mine and mostly sum up his argument. The plain text is my comment. 👍 = I agree, 🔥 = important." (List only marks the page uses.) Inside a quote the reader appears only as `[Ed: …]`; for bold they added, say "[emphasis added]" or remove it.

## Help people find it

Most readers will come from searching for the book plus "summary", "notes" or "review".

- **Title:** `Notes on <Title> by <Author> (<year>)`, unless the site has its own rule. Keep the filename as the bare book title, so `[[Book title]]` links still work.
- **First two sentences:** name the book and the author, and say something specific. They often become the search snippet.
- **`description`:** one line saying what is on the page and the book's main claim ("Summary, key excerpts and commentary on…"). Only promise a summary or review if there is one.
- Claim headings do the rest. Don't stuff keywords in.

## How much to quote

Default to a sentence or two per excerpt, well under half the page. Flag to the owner a quote over about 150 words, a page that is mostly quotes, a short source (a chapter or article), or any figure, table or scanned page. These are prompts to look, not legal limits.

## Before handing over

- Read only the headings: do they tell the argument?
- Trace every opinion to a line in the notes. This is where drafts go wrong most; for a full page, have a subagent check it against the notes.
- Tell the reader: the stage, `[Confirm]` items, titles you drafted, facts you corrected, any line of theirs you left out and why, and how much is quoted.
- Leave the text of the original notes unchanged, and the page unpublished until they say yes. Rufus's standing preference is to ship: he writes notes to be published, so bring him a finished page and at most one real question.
- Once the page is live, mark the source note as done in its frontmatter, so it is clear what has been processed and where it went: `processed: YYYY-MM-DD` and `published_url: <page URL>`. (In Rufus's notebook `published` on a book is the book's year, so don't use it for this.)
