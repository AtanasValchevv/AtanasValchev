# Lessons learned: previous sprint (29–30 Nov 2026)

Evidence levels:
- **VERIFIED**: the lead producer checked the actual file (frame sheets, ffmpeg scene detection, EBU R128 loudness, Whisper transcript).
- **REPORTED**: stated in the progress report or by the user, not independently checked.
- **INFERRED**: a pattern conclusion drawn from the verified items.

Clips inspected: DEWLAB Honest review, OVEN NO.9 "12 a day", OVEN NO.9 Baker's story, HALFLIGHT Night bus, HALFLIGHT "What HALFLIGHT means", LOOPWORK Park band, Theo "Worth it? Coffee", GROUNDWORK Four quiet minutes, HIGH MEADOW main cut, ORAE Fig & rain reel. All are 720×1280, 24 fps, -13.6 to -16.1 LUFS integrated loudness (acceptable for social).

## 1. One template applied to every brand (VERIFIED: 6 of 6 talking clips)
Every UGC/talking clip is the **same structure**: a locked-off, centered, waist-up shot of a person talking to camera for ~10 s (10.04 s in 4 clips), then **one cut** to a product b-roll for the last 3 s.
- No camera movement, no change of framing, no action, no second location.
- The first 2 seconds are visually identical to seconds 3–10, so **there is no visual hook**.
- Result: the clips are interchangeable across brands. Swap the product and the ad still works, which means it says nothing specific.

**Rule:** every video needs at least 3 purposeful shot changes or one continuous motivated move, and the first frame must differ from what a viewer expects. A person talking at a centered camera is an element, not a concept.

## 2. Dead air and timing mismatch (VERIFIED)
- HALFLIGHT Night bus: speech ends at 7.5 s of 13 s. Over 40% of the clip has no words and no new visual information.
- OVEN "12 a day": speech ends at ~10 s of 13 s. DEWLAB: 11.7 of 13 s. LOOPWORK: 6.8 of 10.3 s.
- Clip lengths were set by the generator's default duration, not by the script.

**Rule:** write the script first, time it (≈2.5 spoken words/s for natural delivery), then set shot durations. Trim to the last meaningful frame. No clip carries more than 0.5 s of nothing at the end.

## 3. Garbled or rushed speech (VERIFIED by transcript; partly REPORTED)
- OVEN "12 a day" transcribes as "We only bake 12. I noon, 12 a day." That is a stumble in the first second, the most expensive second of the ad. (Matches the user-reported "strange stall at the start".)
- Theo "Worth it?" reads like a spec sheet ("Who's it for? … Why check? Roast date on the bag? Fair.") and crams 31 words into 15 s.
- HALFLIGHT "What HALFLIGHT means" transcribes as "what **how flight** means". The brand name may not be intelligible (PLAUSIBLE: a small Whisper model; needs a human listen).
- REPORTED: Night bus voice is monotone with weak sync. Theo lip sync not yet checked by ear.

**Rule:** generate voice separately (TTS with direction) or keep on-camera lines to ≤8 words per shot. Run every voiced asset through a transcript check. If the brand name or first line doesn't transcribe cleanly, re-record.

## 4. Product inconsistency inside one ad (VERIFIED)
- DEWLAB Honest review: in the talking shot the product is a **lilac bottle with a white DEWLAB label and silver cap**. The b-roll cut shows a **sage-green dropper bottle with a different label**. Two different products in one 13 s ad.
- HIGH MEADOW main cut: the pouch in shot 1 (large front label, botanical illustration) does not match the pouch in shot 3 (different label layout, different proportions).
- ORAE and GROUNDWORK hold consistent packaging across shots. They were generated from a product reference, which shows the method works when used.

**Rule:** create one product reference image first and pass it as a reference to **every** shot. Keep the product design simple: few printed words, a distinctive shape. The reviewer compares every frame against the reference.

## 5. Generic "AI-perfect" settings (VERIFIED visually)
- OVEN NO.9 baker: identical sun-drenched rustic kitchen with perfectly arranged shelves, the same pose and the same golden-hour light in both OVEN clips. Reads as stock or AI.
- Everything shot at golden hour or in a soft window glow. Nothing is lit by its story.

**Rule:** UGC settings need specific, slightly imperfect detail (a phone charger, a mug ring, a coat on a chair), practical light sources, and plausible framing (phone height, slight tilt). Light should come from where the story says it does.

## 6. Hooks that start slowly (VERIFIED)
- HIGH MEADOW opens on a static packshot for 5 s (cut at 5.0 s).
- ORAE Fig & rain opens on a static bottle with a knife for 4.5 s before the first cut.

**Rule:** the first 1.5 s must contain motion, change or a question. The packshot is the payoff, not the opening.

## 7. What worked (VERIFIED), keep doing it
- ORAE: strong lighting, consistent bottle, a clear sensory idea (fig, mist, rain). Closest to portfolio quality.
- GROUNDWORK "Four quiet minutes": 4 cuts (3/9/13 s), consistent pack, a ritual told in hands-and-process shots. It has rhythm.
- Loudness is within social norms.

## 8. Process failures (INFERRED from the report)
- Volume target ("6 campaigns in 45 minutes", ~35 clips overnight) beat quality gates. Many items are still marked "unverified".
- Audio and lip sync were never checked before more talking videos were queued.
- No script-first timing, no product-reference discipline outside 2 brands, no review gate before scaling.

**Rule for this campaign:** one flagship → render → inspect → critique → revise, and only then expand. Maximum two review rounds. Nothing scales until the flagship passes the checklist.

## Missing evidence
The original Claude chat (course materials, production process, earlier feedback, examples of poor results) was not provided. Course principles are **not** reflected here yet. When it is shared, extract it into `studio/course-principles.md` and reconcile it with this file.
