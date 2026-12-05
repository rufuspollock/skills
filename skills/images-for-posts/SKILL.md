---
name: images-for-posts
description: Use when finding, preparing or captioning an image for a blog post, essay, note or web page (a header image, a portrait, a photo or montage that illustrates the piece), or when writing photo credits. Covers where to look, licences (fair use is fine), preparing the file, and the rule that captions describe while credits go at the end.
license: Proprietary
metadata:
  author: rgrp
---

# Images for posts

## Find one

- **Look for an image that tells the story**, not a generic stock shot: the people, the object, the period. A montage works when the point is a group (e.g. five prime ministers who did the same degree).
- **Wikimedia Commons first.** Use the Commons API (`action=query&prop=imageinfo&iiprop=url|extmetadata`) to get licence, author and a thumbnail URL. Public domain, CC0, CC BY and OGL are all fine.
- **Fair use is fine too** for commentary (Rufus, 2026-12-03): a book cover, a press photo, a still. Don't burn time hunting for a free licence when a fair-use image is the better one.
- The author's own images (an illustration from the original post) are fine to reuse.

## Prepare it

- Store a local copy in the site's images folder for the post, as webp: `cwebp -q 80 -resize 1200 0 in.jpg -o out.webp` (under ~700 KB).
- Montages: `ffmpeg` with `scale=…:force_original_aspect_ratio=increase,crop=…` per tile and `hstack`; greyscale (`format=gray`) makes mismatched photos sit together.
- Always write real alt text: what the image shows.

## Captions and credits

- **The caption says what the image shows**, in one short italic line under it: subject, place, date, and the artist or photographer when the picture's own story matters (e.g. *Painting: François Dubois (c. 1572–84), Musée cantonal des Beaux-Arts, Lausanne.*). No licence, no "via Wikimedia Commons" link in the caption.
- **Credits, if needed, go at the end of the article**, as one italic line before the closing rule, e.g.:

  `*Photos via Wikimedia Commons: Eric Koch / Anefo (CC0); COI (public domain); UK Government (OGL); Prime Minister's Office (OGL); Chris McAndrew (CC BY 3.0).*`

- Credit only when the licence asks for it (CC BY, CC BY-SA, OGL). Public domain, CC0 and fair use need no credit at all: leave it out. Rufus cut these from a Substack cross-post on 2026-12-06: the picture's details matter, its licence doesn't.
- When cross-posting (Substack, Medium), strip any licence credits that crept into captions.

Common mistake: a caption that runs to three lines because the licence credits are in it.
