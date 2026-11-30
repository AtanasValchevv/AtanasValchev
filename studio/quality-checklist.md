# Quality checklist (gate before anything is called done)

Score each 1–10. **Pass = no category below 7, average ≥ 8.** Anything below 7 needs a concrete revision request. Mark each check `inspected` (real file checked) or `on paper` (script/prompt only).

## A. Concept (on paper)
- [ ] Says something only this product can say. Swap in another brand: if the ad still works, it fails.
- [ ] One clear customer insight, grounded in research (with a source) or labeled as an assumption.
- [ ] Not a talking head plus a packshot, unless the concept specifically needs that.
- [ ] No price or discount needed for the ad to work (at least half the campaign).
- [ ] Different from the other concepts in **message and story**, not just in palette or wording.

## B. Hook (0–2 s)
- [ ] Frame 1 has motion, contrast, a question or an unexpected image. No logos or static packshots up front.
- [ ] The hook makes sense with sound off (on-screen text or a visual) and with sound on.
- [ ] The first spoken line is ≤8 words and transcribes cleanly.

## C. Story and pacing
- [ ] Clear progression: setup → tension/change → payoff. Every shot earns its place.
- [ ] Shot durations come from the script timing, not generator defaults. ≤0.5 s of dead air at the end.
- [ ] At least 3 purposeful shot changes, or one motivated continuous move.
- [ ] Spoken pace ≤2.5 words/s. Text on screen ≤7 words at a time, held ≥1.2 s.

## D. Realism (people)
- [ ] Natural skin texture, believable hands (count fingers), plausible movement and gaze.
- [ ] UGC: phone-height framing, practical light, lived-in imperfect details, natural delivery with pauses.
- [ ] Dialogue sounds like a person, not a spec sheet. No fake testimonials or unsupported claims.

## E. Product consistency
- [ ] Every product shot was generated with the same product reference image.
- [ ] Shape, materials, color, engraving and proportions match `product-facts.md` in every frame (inspect frame sheets).
- [ ] Same character: face, hair, wardrobe and location match across shots (use the character reference).

## F. Visual craft
- [ ] Composition is purposeful. Light is motivated by the story. The palette matches the brief.
- [ ] Camera movement has a reason (reveal, follow, intimacy), not a random drift.
- [ ] Typography: brand fonts, inside 9:16 safe zones, legible on a phone, no AI-garbled text.

## G. Sound
- [ ] Music cue points land on cuts or actions (listed in seconds).
- [ ] VO/dialogue intelligible over the music (VO ≈ -14 LUFS, music ducked 10–12 dB under speech).
- [ ] Sound design is intentional (foley for key actions). No unchecked native AI audio.
- [ ] Music source is commercially licensed.

## H. Execution and honesty
- [ ] Status label is correct (FINISHED MEDIA / PREPARATION / AWAITING RENDER / BLOCKED).
- [ ] Every claim traces to `product-facts.md`. Fictional brand is labeled as fictional.
- [ ] Export: 1080×1920 (video) / 1080×1350 (static), captions burned in or provided as SRT.

## Verification methods (when media exists)
Use `mcp__Higgsfield__sandbox_exec`:
- Frame sheet: `ffmpeg -i in.mp4 -vf "fps=8/DUR,scale=150:-1,tile=8x1" -frames:v 1 sheet.jpg`, then view it via `image_paths`.
- Cuts: `ffmpeg -i in.mp4 -vf "select='gt(scene,0.3)',showinfo" -f null -`
- Loudness: `ffmpeg -i in.mp4 -af ebur128 -f null -`
- Speech: faster-whisper `base.en` transcript with timestamps. Check the brand name, the first line and where speech ends.
