---
name: animated-explainer
description: Use when making a short animated explainer or narrated animation with a voiceover (SVG or HTML animation, ElevenLabs or other text-to-speech voice), when timing pictures and captions to a voice take, when a cloned or synthetic voice sounds choppy or artificial, or when publishing such a piece on a site. Not for writing the script itself (see voiceover-script).
license: MIT
metadata:
  author: rgrp
  status: draft
  origin: Reason Commons two-minute explainer (5-6 Dec 2026), live at https://reasoncommons.com
---

# Animated explainer

A short animation with a voiceover, built so the pictures follow the audio. The first attempt (25 stitched clips, pictures timed by hand) was called "crazy"; the rules below came from fixing that.

## Order of work

1. **Script first.** Write it with [voiceover-script](../voiceover-script/SKILL.md) and get the text approved before any animation or audio work. Why: a script change after recording wastes both.
2. **Then one voice take**, then time the pictures to the audio, never the audio to the pictures. Why: speech length can't be fixed by hand; pictures can.

## The voice

3. **One continuous take**: a single text-to-speech request for the whole script. Why: stitched short clips make the voice change every few seconds.
4. **Ask for character timestamps with the audio** (ElevenLabs `/v1/text-to-speech/{voice}/with-timestamps`) and derive all timing from them. Why: no hand timing, and a re-take re-times itself.
5. **Model matters more than settings.** With the same professional voice clone, `eleven_multilingual_v2` gave 49 pauses over 0.3s in 111s and sounded artificial; `eleven_v4` gave 29, all at sentence ends, and was accepted. Try the newer model first.
6. **You can't hear, so measure**: `ffmpeg -i take.mp3 -af silencedetect=noise=-35dB:d=0.3 -f null -`. Then send the person two or three candidate takes to choose from. Higher stability gives a calmer, less emphatic delivery: for Rufus, stability 0.9 and speed 0.93 on eleven_v4 is the default.
7. **Pauses follow punctuation.** A full stop makes a pause. Join short sentences with commas inside a passage; use paragraph breaks only between moments.
8. **Secrets.** The API key is read from the environment and must never be printed. In Rufus's setup: `dotenvx run --quiet --strict -f ~/src/rufuspollock/secrets/.env -- <cmd>` (see the `secrets` skill).

## The animation

9. **One SVG stage; every animated value is a function of time**, and the audio element is the clock. Why: scrubbing, `?t=` and re-timing all work for free.
10. **Write the timeline against named anchors** ("the moment he says 'Barbara Minto'"), held in a TIMING block of anchor times. Generate those times from the alignment with a script that fails loudly if an anchor phrase is missing or repeated. Why: a new take or a small script edit then needs no hand re-timing.
11. **Captions come from the same alignment**: every sentence shown as it is spoken, long ones split at a comma. Why: the piece then works with the sound off.
12. **Captions carry the words, so the stage carries pictures**, not big repeated text.
13. **One example runs through the whole piece, worded identically everywhere.** The on-screen question drifted from the script twice; check by searching for it.

## Checking

14. **Play it in real time.** Drive a headless browser with autoplay allowed, log the audio clock against the current scene and caption every few seconds to the end, and take screenshots at key moments (a `?t=<seconds>` parameter opens paused at that moment). Look at the screenshots: overlaps and stale elements only show there.
15. **Browsers block sound until a click.** Open on a poster frame with one Play button so picture and sound start together. Keep a mute control.

## Publishing

16. Make a self-contained player (HTML, mp3 and images in one folder). Embed it in a site page with an iframe, give it an easy URL and a share image (`og:image` from a screenshot), and offer "open full screen" for phones. For review, show the person the self-contained player as a shareable link they can open on a phone (in Claude, an artifact), not a deploy to a staging site; go live only after their OK.
17. Keep the take's alignment JSON and both scripts (voice and timing) beside the animation so anyone can re-record.

## Scripts

Worked examples, to copy and adapt, not to run as they are:

- [references/voice-take.py](references/voice-take.py): one request, writes `voiceover.mp3` and `alignment.json`. Change the voice id, model and script path.
- [references/make-timing.py](references/make-timing.py): finds each anchor phrase in the alignment and rewrites the TIMING block (`A` and the captions) in `index.html`. Change the anchor phrases.
