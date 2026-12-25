# Combining two photos

Read when putting two photos side by side as one image.

- Compose each half for its own frame. Don't crop a finished pair.
- Black and white makes photos from different periods sit together. Use colour when both are recent.
- Butt the halves together with no line or gap. Blend only if nothing important is near the join: a fade eats faces.
- Keep the point of each half near the join, so a square crop still shows both.
- Give both sides equal dignity: don't pick the most miserable or most exotic picture.

```bash
ffmpeg -i a.jpg -i b.jpg -filter_complex "[0]scale=750:1000:force_original_aspect_ratio=increase,crop=750:1000,format=gray[a];[1]scale=750:1000:force_original_aspect_ratio=increase,crop=750:1000,format=gray[b];[a][b]hstack" -frames:v 1 pair.jpg
```

For colour, use `format=rgb24`. To move a crop, add offsets: `crop=750:1000:x:y`. For 1200×630, use halves of 600×630.

**Caption:** *Left: Hadza hunters near Lake Eyasi, Tanzania, 2008. Right: a garment sweatshop, about 1900.*

**Licence:** a pair that includes a CC BY-SA photo carries that licence too. Don't crop or combine photos under a no-derivatives (ND) licence. Say what was changed: `*Photos: Hadza hunters by Woodlouse (CC BY-SA 2.0); sweatshop from the Kheel Center, Cornell University (CC BY 2.0); the two combined, cropped and in black and white (CC BY-SA 2.0).*`
