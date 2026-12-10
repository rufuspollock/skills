---
name: moving-a-site-to-flowershow
description: Moving an old website (Hugo, Jekyll, WordPress export, static HTML) into a Flowershow site, usually as a subfolder of a bigger site, keeping every old address working and redirecting the old domain. Use when asked to "move/merge/fold X site into Y", "bring the old site over", "archive this site under /x", "redirect the old domain", or to convert copied HTML pages into proper Markdown. Not for starting a new Flowershow site from scratch (use flowershow).
license: MIT
metadata:
  author: rgrp
  status: draft
  origin: imedproject.org moved to openrevolution.net/imed, 2026-12-10 (worked example in open-revolution/openrevolution, projects/2026-funding-models/imed-move/)
---

# Moving a site to Flowershow

Goal: the old site lives at `<new-site>/<prefix>`, looks like itself, and **every old address** reaches the same content through a 301.

## 1. Inventory first

- List every address: the sitemap, plus PDFs, data files and images it links. Mirror the live site (fetch each path, log status) so you have something to check against and to copy pages that exist only as generated HTML (team pages, list pages).
- Get the source too if there is one (Hugo `content/` + `static/`). Source Markdown converts far better than scraped HTML.

## 2. Convert to Markdown at the same paths

Write a converter script; never hand-edit hundreds of pages.

- One `.md` per old page at the **same path** under the prefix: `/faq/x/` → `<prefix>/faq/x.md`; a section with children → `<prefix>/faq/index.md`. Flowershow serves both with and without trailing slash, so no `index.html` files and no per-page redirects.
- Rewrite root-relative links and `src`s to the prefix (`/img/a.png` → `/<prefix>/img/a.png`), including bare paths in front matter and absolute links to the old domain.
- Demote headings one level if the body has an `h1`: Flowershow renders the title as the `h1`.
- Generate list pages the old generator built (blog index, FAQ index, tags) from front matter: sort, date, link.
- Copy static assets to `<prefix>/` at their old relative paths.
- Add a small breadcrumb back to the prefix home on every page.
- Drop duplicated lines the theme now shows (date under title).

## 3. Home page in `layout: plain`

To match the old look: `layout: plain` keeps the site navbar and footer and lets the page carry raw HTML.

- Put the CSS in a `<style>` block in the page; **prefix every selector with `#mdxpage`** or the site CSS wins.
- Load web fonts with a `<link rel="stylesheet">` in the body; `@import` inside the `<style>` did not load.
- Check at 1280px and 375px with headless Chrome screenshots: no sideways scroll, fonts and colours match the old site.

## 4. Redirect the old domain

Domain on Cloudflare: one redirect rule on the zone, all incoming requests, dynamic target `concat("https://<new-site>/<prefix>", http.request.uri.path)`, preserve query string, **301**. The zone must be active (nameservers propagated) before it fires.

## 5. Check every address

Loop over the full inventory through the **old** domain, follow redirects, and require a 200 at the end for each. Report the count (e.g. "201/201 at 200"). Spot-check a handful in a browser: images load, links stay inside the prefix.

## Mistakes seen

- Copying the HTML as-is plus a redirect per `index.html`: works but is unmaintainable; convert to Markdown.
- Images in generated pages still pointing at `/img/` (root), not the prefix.
- Page styles losing to site CSS (missing `#mdxpage` prefix).
- Declaring the redirect done before the zone was active.
