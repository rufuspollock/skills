---
name: images-for-posts
description: Use when illustrating a blog post, essay, note or web page (finding, choosing, pairing, preparing or captioning a header image, portrait, photo, old print or montage), when making its social, SEO or Substack preview image, when a preview is badly cropped, or when writing photo credits. Not for charts and data graphics.
license: Proprietary
metadata:
  author: rgrp
---

# Images for posts

## Decide what the image must do

Name the argument in one line, then give each image one job:

- **Lead and preview: the claim, at a glance.** It must work at thumbnail size with no caption. Prefer one photo that makes the point alone; if the claim is a contrast, try two side by side ([pairs.md](pairs.md)). For a group of people, a montage works (five prime ministers who did the same degree).
- **Beside the text: the thing being discussed.** If the post argues against an old idea, show that idea in its own period's pictures (an engraving, a poster).
- **Diagram: the mechanism.** Keep it in the body; it makes a weak lead.

## Choose for feel

- **Real over made.** Real photographs, engravings and paintings. Don't draw or mock up figures unless asked.
- **People in their setting**, not close-ups. Match the number to the claim: a group for a way of life, one small figure for isolation. Check that the picture doesn't suggest the opposite of the point.
- **Specific:** a named place, people and date, not a stock shot.
- **Dignity:** avoid pictures that demean the people in them, and undressed children. Check whether a photo is posed (tourist lodges often are). Never imply something about identifiable people (lonely, poor) that the source doesn't say.
- **Black and white** unifies photos from different periods. Use colour when both are recent.

## Find it

- **Wikimedia Commons first**, through its API (`prop=imageinfo&iiprop=url|size|extmetadata`) for licence, author, date and thumbnail. Send requests one at a time, about 1.5 s apart. If search is refused, use `generator=categorymembers` or exact file titles.
- Then Openverse (searches Flickr), and museum and university collections (the Met, MIT, Wellcome) through web search.
- **Look, don't guess from titles:** put 20–40 thumbnails on one numbered contact sheet and view it.
- **Fair use is fine** for commentary (a book cover, a press photo, a still). Don't hunt for a free licence when a fair-use image is the better one. The author's own images are fine too.
- Read the source page for date, place and licence before captioning.

Show Rufus 2–4 finished options with one recommendation, not a list of links. **Agree the lead and test its crops before the first upload**, so a live post changes once.

## Prepare it

Make up to three files:

1. **Substack preview: 3:2 JPEG, 1500×1000.** Sites crop a preview to 3:2, 16:9, 1.91:1 and square. From 3:2 the wide crops trim only top and bottom, so keep faces and the point inside the middle three quarters of the height. A square keeps two thirds of the width, and not always the middle.
2. **Site preview (Flowershow's `image:`): 1200×630**, used as is.
3. **Body images: webp** in the site's images folder for the post, `cwebp -q 80 -resize 1200 0 in.jpg -o out.webp`, under about 700 KB. The lead can reuse either preview picture.

- **Test the crops:** cut the preview to 16:9, 1.91:1 and a square, and view them at 300 px wide. After publishing, look at the live front page, not just the editor's preview.
- Replacing a published image? Use a new filename, or old copies stay cached.
- Write real alt text: what the image shows.

Combining two photos: read [pairs.md](pairs.md). Publishing on Substack, or its crop looks wrong: read [substack.md](substack.md). Optional worked example, with the rejected options and why: [example-swoosh.md](example-swoosh.md).

## Captions and credits

- **The caption says what the image shows**, in one short italic line: subject, place, date, and the artist when the picture's own story matters. E.g. *Hadza hunters near Lake Eyasi, Tanzania, 2008.* No licence and no "via Wikimedia Commons".
- **Credits go at the end of the article**, before any appendix, as one italic line; on a cross-post, in the Colophon, and strip any that crept into captions. E.g. `*Photos: Hadza hunters by Woodlouse (CC BY-SA 2.0); UK Government (OGL).*`
- Credit only when the licence asks (CC BY, CC BY-SA, OGL). Public domain, CC0 and fair use need none.
