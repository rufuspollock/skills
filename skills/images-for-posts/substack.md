# Substack images

Read when a post goes on Substack or its preview is badly cropped.

## Where the preview image shows

One file, the post's social preview, is cropped automatically to fill each of these. The crop favours whatever Substack's software finds interesting, not the centre, so a wide image can lose one whole side.

| Where | Shape |
| --- | --- |
| Front page, wide window (top post) | 3:2 |
| Front page, narrow window or phone (top post) | 16:9 |
| Archive and post lists | square, about 72 px |
| Link previews elsewhere (`og:image`) | 16:9, 1200×675 |
| "Edit social preview" dialog | about 1.91:1 |

So upload **3:2, 1500×1000**. The dialog is the one place that looks fine whatever you do: don't judge by it.

Shapes depend on the publication's theme and may change. To re-measure, open the front page at 1440 px and at phone width and read each image's address: `w_1456,h_970,c_fill,g_auto` means a 3:2 fill with an automatic crop.

## Changing images in a published post

These steps were tested on a published post; a draft uses the same editor.

- **Preview:** Settings → Social preview → Edit → upload → Save. It goes live at once, without pressing Update.
- **Body:** paste an `<img>` whose address is public (e.g. already on rufuspollock.com). Substack makes its own copy. The toolbar's hidden file input did not work.
- Put captions in Substack's own caption field, and credits in the Colophon.
- **Update now** may ask for a code sent to Rufus's email. Only he enters it, so make every change first.
- The update screen has shown no email option for a published post. Check that before pressing it.
- Afterwards check the live post and the front page at both widths.

## Publishing a new cross-post

Tested 2026-12-28 with the Point Break review.

- Use Rufus's own Chrome (Claude in Chrome), not Aside.
- Open `/publish/post?type=newsletter` and paste the whole body as HTML into the editor. `<figure><img><figcaption>` with public image addresses becomes captioned images; Substack copies the files.
- Fill the title and "Add a subtitle…" boxes. "Add a description…" is a different field.
- End with a `Colophon` heading and "Originally published at rufuspollock.com/…", linked.
- Compare the saved draft with the source before publishing (`/api/v1/drafts/<id>`, `draft_body`).
- Publish: Continue → "Send to everyone now" → "Publish without buttons" → a code sent to Rufus's email, which only he enters. Every browser tried asked for it. Each attempt sends a new code, so press publish once, when he is ready.
- "Send to everyone now" emails the whole list and can't be undone: get his yes for the email, not only for the post.
- The public archive list is cached for a few minutes; check the dashboard or the post's own address.
