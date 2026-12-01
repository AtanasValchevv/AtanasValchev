# MORROW · Review round 1 · FLAGSHIP "The Curtain" (30 s, 9:16)

**Status of the work under review:** AWAITING RENDER (no flagship video or start frame exists). P1, P2 and N1 were rendered and inspected by the lead producer (PASS, per the lead's report; I did not inspect them). N2, L1 and L1W are still rendering.
**Review type:** **ON PAPER.** Every score below is on paper. I did not watch, hear or inspect any media for this round.
**Reviewer:** Quality Reviewer · 2026-12-01
**Files reviewed:** `02_directions/directions.md` §2 · `04_scripts/scripts.md` §1 · `05_production/references.md` · `05_production/flagship-the-curtain.md` · `00_brief/product-facts.md` · `00_brief/decisions-log.md` · `studio/lessons-learned.md` · `studio/quality-checklist.md`
> FICTIONAL BRAND, portfolio spec work.

---

## 0. Verdict

**REVISE** (not kill). The concept is the strongest in the MORROW set, and the strongest the studio has written so far: light is the protagonist, the swap-brand test passes, it is price-free, has no claims risk, and needs one actor in one room. The weak part is the package as written. Four shots ask Seedance for things it does badly (a hand entering and turning a small dial, curtain cloth physics with a walk, a curtain that "falls shut" on its own, slow light ramps inside one clip), and **one script decision gives away the twist at 3 s**.

**Scores (all on paper):** Hook 6 · Clarity 6 · Originality 8 · Realism 6 · Product consistency 7 · Pacing 7 · Sound 7 · Execution 6. **Average 6.6. Fails the gate** (four categories are below 7, and the average is under 8).

Do the fixes below **before** any start frame (SF1–SF8) is rendered. Most of them change prompt text, not budget. The new end frames (SF1b, EF6) and the revised SF5/EF5 pair replace or add only about 3 images.

---

## 1. Top fixes, ranked

| # | Fix | Why it is ranked here | Affects |
|---|---|---|---|
| 1 | **Move "London sunrise: 08:04" from shot 2 (3.0–5.6) to the curtain reveal (19.6–22.2).** Hold "06:00" from 0.0 to 4.2, across the 2.5 cut. | The super gives away the twist 16 s early. The directions say the open loop is "answered only when the curtain opens on night", but the viewer already knows at 3 s that the sun is not up. Moved, the super becomes the punchline (06:30 on her face, night through the glass, then "sunrise 08:04"). | Script, edit |
| 2 | **Shot 5: no hand entry. The hand is already on the dial in the start frame. Rebuild SF5/EF5 as a near-identical pair, so the hand moves a few degrees and only the light changes.** Add a stills fallback. | A hand coming in from off-frame, "finding" a 1 cm knurled dial and turning it, with a start→end interpolation from *no hand* to *hand*, is the highest-risk motion in the film (fused fingers, a hand morphing into existence, the dial sliding). It is also the product's only interaction, so it cannot fail. | SF5, EF5, V5 |
| 3 | **Shot 6: add an end frame EF6 (curtain open, exterior night, Nell holding the curtain edge). Start her one step from the window, not 2–3 steps. Add a cut-on-action fallback (6a/6b).** | V6 asks for a follow move, three steps, a cloth pull at 1.5 s and an exterior that no reference image shows (L1 and L1W have the curtain closed). As written, the model invents the street. Three steps in 1.5 s is also a rushed gait. | SF6, new EF6, V6, SFX |
| 4 | **Shot 7: the curtain does not "fall shut" on its own.** Curtains on a rail stay where you leave them. She draws it closed, or (fallback) she turns her face from the window into the warm room. | This is a physics error that a viewer will notice and that the model will render strangely (cloth sliding on its own). | V7, SF7, SFX |
| 5 | **No light ramps inside a single generated clip** (V2, V3, V4). Render each clip at a constant light level and do the ramp as a grade keyframe in CapCut. V1 and V5 keep their light change, but driven by a start/end pair of near-identical frames, each with a stills fallback. | Slow brightness changes inside one Seedance clip tend to pump, step or flicker. A grade ramp is controllable and invisible when the source is out of frame. | V1–V5, edit |
| 6 | **Shot 3: rewrite the "leading edge of light spreading" idea.** A brightening point source does not make a travelling edge, so the model will draw a spotlight sweep. The camera reveals objects in warm light that is already there. | It is physically wrong, so it reads as AI, and it is the hardest instruction in the prompt. | V3, SF3/EF3 |
| 7 | **Hook frame 1: a bigger ember, a cool reflection for two-colour contrast, a 2% push, and "06:00" on screen from frame 0** (hard in, no fade). | A near-black first frame with one dot reads as a loading screen on a phone in a bright feed. | SF1, new SF1b, V1, edit |
| 8 | **Kill in-frame text and screen sources:** the phone lies face-down with a dark screen, the paperback has a plain cover, and the building opposite has no signs. | A lit phone is a third light source, the model may write a clock or UI on it, and it contradicts the brand's "no screen" idea. Generated book covers and shop signs bring garbled text. | L1 (if not yet accepted), SF2, SF3, EF3, SF5, SF8 |
| 9 | **Fix the sodium → cool-white LED leftovers and log the decisions.** The script and directions still say "sodium" (scripts.md lines 20 and 26, directions.md §2 shot 2). The LED, pale-oak table and shot-3 order decisions are not in `decisions-log.md`. | It is the brief the next agent reads. Someone will write "sodium orange" into a re-roll. | Scripts, directions, decisions-log (owners: scriptwriter, CD, lead) |
| 10 | **Music: build the cue sheet as a two-segment music edit**, not a hope that a 60 BPM library track swells at 15.0 and rests at 12–13. Fix the "window opened" exterior sound (the sash stays closed). Set the project to 24 fps. | The cue plan is precise, but a stock track will not obey it. | Edit, sound |
| 11 | **Verify the `genre: "drama"` parameter** with `models_explore` (it is not in the parameter list checked in references.md §header), or drop it. Add P2 to V7's references. Fix SF4's cool-fill direction. | Small issues, but each one costs a render if it is wrong. | Settings, V7, SF4 |

---

## 2. Scores with weaknesses and concrete revisions (all ON PAPER)

### Hook · 6 · on paper
- **Weakness:** frame 1 = "Macro on the frosted opal dome, off-state, almost black. A single ember point…" (script 0.0–0.4; SF1 "a single small ember point… the rest of the glass barely visible"). The "06:00" super fades in at 0.4, so frame 1 has no text.
- **Why it hurts:** on a phone in a bright feed, a near-black frame with a dot reads as a buffering video. The checklist wants motion, contrast or a question in frame 1. Here the motion depends on Seedance producing a visible bloom in the first 10 frames, which is not guaranteed.
- **Revision:**
  1. "06:00" goes **hard in at 0.0** (no fade in), holds to 4.2 and fades out over 0.3 s. Sound-off, the first frame now asks "what is happening at six?"
  2. SF1: replace "a single small ember point low inside the glass, the rest of the glass barely visible" with: *"a small ember glow about the size of a fingertip, clearly visible, low inside the glass, softly lighting the satin texture around it; a thin, cool blue-white reflection from a street light runs down the right edge of the glass."* That puts both of the film's colours (ember and night blue) in frame 1.
  3. V1: add *"very slow push-in, about two percent over the shot"*, so frame 1 has camera motion even if the glow change is subtle (prompt in §4).

### Clarity · 6 · on paper
- **Weakness 1 (major):** "London sunrise: 08:04 (fades in 3.0, holds to 5.6)". The directions' own logic, "the open loop… is answered only when the curtain opens on night", is broken at 3 s. By 19.0 the viewer already knows it is dark outside, so the reveal confirms rather than surprises.
- **Revision:** remove the super from shot 2. Add **"London sunrise: 08:04"** at **19.6 → 22.2** (2.6 s hold, 3 words, same style and position as "06:30") over the open-curtain frame, 0.6 s after the curtain swish and the music drop. The sequence on screen becomes 06:00 → 06:30 → (curtain: night) → sunrise 08:04 → "Morning shows up before you do." The viewer does the maths at the moment of the reveal.
- **Weakness 2:** after shot 5 some viewers may read the story as "she switched a lamp on". The evidence that the light rose *by itself* is shots 1–4 only.
- **Revision:** keep the 06:00 → 06:30 supers (they are now the only explanation, so they must stay legible). In shot 4, Nell's hand must not be near the lamp (it is not, as written). Do not cut any of shots 1–4 for time.
- **Weakness 3:** the shot 7 curtain "falls shut" (see Realism), and the sound design says "window opened to the street" (cue sheet 19.0–25.0), but she only opens the curtain. Fix in Sound.

### Originality · 8 · on paper
No revision needed. An ad that reveals it is still night, inside a category that sells "sunrise", is a real reversal. The two-source palette and the absence of VO set it apart from the other three concepts. One risk to watch at render: the hero shot 8 must not drift into generic "warm lamp in a cosy room" stock. Keep the coat, the water glass and the unmade duvet visibly in the background.

### Realism · 6 · on paper
| Shot | Weakness (quoted) | Why it hurts | Revision |
|---|---|---|---|
| 5 | V5: "A woman's bare right hand enters from frame left, finds the small knurled brass dial… and turns it one small notch", with `start_image` SF5 (no hand) → `end_image` EF5 (hand) | Hand-on-small-object close-ups are among AI video's worst cases. Interpolating from no hand to a hand invites a hand forming out of the dark. "Finds" means searching motion, more frames of fingers to get wrong. | New SF5/EF5/V5 in §4: the hand is already gripping the dial in the start frame, the motion is a few degrees of rotation, the end frame is an edit of the start frame. Plus a stills fallback. |
| 6 | V6: "walks… to the window (three short steps). At about one and a half seconds she takes the edge of the heavy… curtain and pulls it open" | Three steps plus a grab plus cloth physics in 1.5 s is rushed and multi-action. The exterior has no reference, so the model invents it. | SF6: she is **one** step from the window, her right hand rising toward the curtain edge. Add EF6 (curtain open, exterior, her hand still on the edge). Fallback: cut on action (6a/6b). Prompts in §4. |
| 7 | V7: "she lets go of the curtain edge and the heavy linen falls shut across the window" | Physically wrong: a curtain on a rail does not close when released. The model will slide it on its own or tear it. | She **draws** the curtain closed with the hand that holds it. Fallback: she turns her head from the window into the warm room (head turns are reliable), the swish is heard off-screen, and shot 8 already shows the closed curtain. Prompt in §4. |
| 3 | V3: "follows the leading edge of the lamp's light as it spreads outward across the room" | A brightening lamp lights everything at once, with falloff. A moving edge implies a beam, so the model will render a spotlight sweep, which reads as fake. | The light level is constant in the render. The camera reveals objects already in warm light, dimmer with distance. The warming is a grade keyframe. Prompt in §4. |
| 2, 4 | V2: "growing almost imperceptibly brighter". V4: "warm gold lamplight slowly strengthens on her cheek" | Small in-clip brightness ramps tend to come out as flicker or exposure pumping, worst of all on a face. | Delete both phrases. Constant light in both renders. The progression is carried by the cut between shot levels (as the production note says, "the light changing level between shots"). |
| 4 | SF4: "the far side of her face falls into deep blue-black with a very faint cool edge from the street light through the curtain gap **behind her**" (the storyboard says "blue fill… at frame **left**") | By the room geography, Nell sleeps on the table side, facing the table, and the window is beyond the table. Street light cannot come from behind her. The two documents also disagree with each other. | Replace with: *"the far side of her face falls into deep blue-black shadow; no other light on her."* Simpler, and correct. |

### Product consistency · 7 · on paper
Good discipline: P1/P2 are on every product shot, the canonical string is pasted identically, and engraving legibility is required only in shots 5 and 8. Remaining risks:
- **V1/SF1** paste the full canonical text, including "the word MORROW laser-engraved". The hook must have no text, and SF1 handles this ("no engraving visible"), but **V1 does not**. Add to V1: *"The walnut base and its engraving stay below the frame and are never seen."*
- **V7** shows the glowing lamp soft in the background, but its refs are N1, N2 and L1W only. **Add P2** (4 images in total).
- **Engraving at 720p:** in shot 8 the engraving is "small" on a lamp about 30% of the frame wide. At 720p it will be a few pixels tall and may shimmer in a push-in. **Make the fallback the default comparison:** render V8, then also build the still SF8 (2k) with a 100 → 103% scale keyframe over 4.0 s. Use whichever has stable letters on a frame-by-frame check. A still at 2k will be sharper than upscaled 720p.
- **Phone on the table** ("a phone with a white charging cable", [ROOM] block): the model may light the screen. That would add a third light source, possibly with generated clock or UI text, and a screen on the bedside of a "no screen" product. Add to SF2, SF3, EF3, SF5 and SF8: *"the phone lies face-down, screen dark."* If L1 has not passed yet, add it to L1 too.

### Pacing · 7 · on paper
- **Shot 2 (2.5–6.0)**, a locked wide for 3.5 s, will be textless once the sunrise super moves. **Revision:** "06:00" holds across the cut to 4.2 (Hook fix). The breathing duvet plus the bus SFX at 4.5 carry the rest. Do not shorten the shot: the 6.0 cut lands on the music downbeat.
- **Shot 6** is crammed (walk + pull + stop inside 1.5 s of clip). **Revision:** start one step away. The step runs 17.5–18.4, the grip 18.4–18.7, the pull completes at 19.0, then a 3.5 s hold on the night window. Footsteps SFX: 1–2 steps at 17.6–18.4 (not "3–4 steps 17.6–18.8").
- **19.0–26.0** has no music for 7 s. That is a good, deliberate choice for the emotional peak, as long as the sunrise super (19.6) and the smile (24.0) give the eye new information at least every 2–3 s. With fix 1, they do.

### Sound · 7 · on paper (and I cannot hear timbre or emotion; nothing exists to hear yet)
- **Weakness 1:** the cue sheet assumes a library track does what the edit needs: "no new notes 12.0–13.0", "piano swell at 15.0", "resolves… at 26.0". A 60 BPM stock track will not do this by itself.
  **Revision:** build the music as **two segments.** Segment A runs 6.0–19.0: choose an in-point where the track's first clear note lands on 6.0, and pick a track whose phrase peak or sustained chord can be aligned to 15.0 (with sparse playing, slide the in-point, check that a rest or a decaying note covers 12.0–13.0, and accept one soft note if not). Hard cut to -30 dB over 4 frames at 19.0. Segment B is the track's own **final resolving chord**, placed at 26.0 and left to ring to 30.0. Record the track ID and licence in INDEX.md (as planned).
- **Weakness 2:** "19.0–25.0 SFX exterior bed: distant city hum, faint traffic, cold air tone", "Window opened to the street". She opens a curtain, not the sash.
  **Revision:** *"19.0–25.0: exterior through closed glass: a muffled low city hum, one distant car, about 6 dB lower than a window-open bed, no air tone."* SF7 also says "beside the open window". Change it to "beside the uncovered window, the sash closed".
- **Weakness 3:** 25.0 "softer curtain swish" stays only if V7 renders the draw. With the head-turn fallback, the swish plays off-screen at 25.0. Same timing, fine either way.
- Good, and kept: the dial click at 14.9 before the swell at 15.0, the -6 dB music duck around it, no native AI audio, a -14 LUFS target, and cuts on whole or half beats at 60 BPM.

### Execution · 6 · on paper
- **Sodium vs cool-white LED (the lead asked me to check this).** All production prompts are consistent: SF2, V2, SF3, EF3, SF6, V6 and the [ROOM]/[LIGHT RULE] blocks say "cool-white (LED) street lamp", and SF4/SF7 say "cool"/"blue-white". **The upstream documents are not:** `scripts.md` line 20 ("the sodium street lamp outside") and line 26 ("sodium street lamp glow"), and `directions.md` §2 shot 2 ("a sodium street lamp"). **Revision:** the scriptwriter replaces both with "cool-white LED street lamp", and the CD makes the same change in directions §2. The lead logs three decisions in `decisions-log.md`: cool-white LED street lamp, pale oak bedside table, shot 3 order reversed (references.md §0 lists these as "flag for decisions-log", and none is logged yet). The script's "street-lamp blue" (shot 7) stays valid, because the grade (Temperature -5) pushes the LED toward blue.
- **Street lamp position:** the notes say "upper left of the window from the room", but no prompt says it. Add *"the street lamp at the upper left of the view"* to EF6 and V6, and check L1 for it when it lands.
- **`genre: "drama"`** is not among the parameters verified with `models_explore` in references.md. Verify it or drop it. An unknown parameter can fail the job or be ignored silently.
- **Frame rate:** the plan is a 30 fps project with likely 24 fps sources, and the document itself warns about judder in shot 3. **Revision:** set the CapCut project and export to **24 fps** from the start (Meta accepts 24). Every cut point is a whole frame at 24 fps (2.5 s = frame 60, 14.5 = 348, 17.5 = 420, 22.5 = 540).
- **Model choice:** stay on Seedance 2.0 at 720p for every shot. Seedance 2.5 (480p, up to 30 s) would make the engraving and Nell's face unusable at 1080×1920, and one long generation gives up per-shot control. Do not use it for this film.
- **Status labels:** correct (AWAITING RENDER on both production files, PREPARATION on the script). Fictional-brand label present. No claims beyond product-facts; "London sunrise: 08:04" is sourced (F10, solstice figure; swap it outside late December).

---

## 3. Continuity check, shot to shot (on paper)

| Cut | Light level | Nell / position | Curtain | Issue → fix |
|---|---|---|---|---|
| 1→2 | EMBER → EMBER | n/a → asleep, table side, face away | closed, gap | OK. With the fix, "06:00" bridges the cut. |
| 2→3 | EMBER → (constant GOLD render, graded from darker) | duvet edge at frame left | closed, gap stripe | V3 ends on GOLD. Grade keyframe 6.0→11.0 (see §4). |
| 3→4 | GOLD → GOLD | asleep, facing the lamp (frame right) | n/a | Remove "slowly strengthens" in V4. Fix SF4's cool fill (see Realism). |
| 4→5 | GOLD → GOLD→WHITE at 15.0 | her hand from frame left; matches the eyeline in shot 4 | n/a | Hand already on the dial (fix 2). Book, glass and phone (face-down) as in shot 3. |
| 5→6 | WHITE → WHITE | elliptical jump: hand on dial → one step from the window | closed, gap (add "with the same narrow gap" to SF6) | OK as an ellipsis. Do not show her getting out of bed. |
| 6→7 | WHITE + cool on the window side | at the window, **holding the curtain edge** | open, to the right | V6 must end with her hand still on the edge (EF6). SF7 already has it. Add "she keeps hold of the curtain edge" to V6. |
| 7→8 | WHITE + cool → WHITE only | n/a | closed (SF8 background: "the closed rust-brown curtain") | Shot 7 must end with the curtain closed, or the head-turn fallback with the swish heard off-screen. Either way, shot 8 shows it closed. |

Light rule ("never brighter than the next shot before 15.0") holds as written. The frame-sheet check after render must confirm it.

---

## 4. Rewritten prompts (paste-ready; [PRODUCT] = the canonical string, pasted in full as usual)

### Shot 1
**SF1:** apply the Hook revision above (a fingertip-sized ember, the cool reflection on the right edge). Everything else unchanged.

**SF1b (new end frame, `seedream_v5_pro` edit, refs SF1, P2):**
> Edit the first reference image. Keep the camera, framing, focus, glass texture and the thin cool reflection on the right edge exactly the same. Change only the glow: the deep amber light now fills the lower third of the dome, brightest at the bottom and fading upward, the top of the dome still almost dark. The walnut base and engraving stay out of frame.

**V1** · `duration: 4` · `start_image` SF1 · `end_image` SF1b · `image_references` P2, P1 · use 0.0–2.5
> Locked-off extreme macro on the lower curve of the frosted glass dome of the MORROW sunrise light: [PRODUCT]. The walnut base and its engraving stay below the frame and are never seen. A very slow push-in, about two percent over the whole shot. The amber glow low inside the glass grows smoothly and evenly from a fingertip-sized ember until it fills the lower third of the dome, always brightest at the bottom and fading upward, with no steps or pulses in brightness. The thin cool reflection on the right edge of the glass stays constant. Nothing else moves. Dark room. Real frosted-glass texture, fine film grain.
> Avoid: flicker, pulsing, sparkles, light rays, the glass changing shape, camera shake, any text.

*Fallback:* SF1 → SF1b as stills, a 2.5 s crossfade in CapCut with a 100 → 102% scale keyframe. Within one framing, this reads as the light growing, not as a transition.

### Shot 2
**V2:** delete "growing almost imperceptibly brighter". Add to SF2: *"the phone on the bedside table lies face-down, screen dark."*

### Shot 3
**SF3 / EF3:** render both with the lamp at **GOLD** (the locked string), not EMBER. Add to both: *"the phone lies face-down, screen dark; the paperback has a plain dark cover with no lettering."* EF3 is rendered with SF3 **and L1** as references (already listed), so the radiator, curtain and chair match the plate.

**V3** · `duration: 6` · `start_image` SF3 · `end_image` EF3 · `image_references` L1, P2 · use 0.5–5.5
> One continuous slow lateral dolly to the right along the bedroom's far wall at bedside-table height, constant speed, no shake. At frame left the MORROW sunrise light: [PRODUCT], lit from inside with a warm gold glow, brightest at the bottom of the dome and fading upward; it leaves frame left in the first second. As the camera travels, objects come into view one after another, each already lit by the lamp's warm light and slightly dimmer the further they are from it: the face-down paperback with a plain dark cover, the phone lying face-down with its white cable trailing off the table edge, the half-full water glass with a warm highlight on its rim, the bare off-white wall, the white radiator and the closed rust-brown curtain with a thin cool blue-white stripe at its gap, and finally the bentwood chair with the navy wool coat in soft warm half-light. The light level stays constant; only the camera moves. Objects stay rigid and in place. Fine film grain, low-key.
> Avoid: the light changing brightness, a moving beam, a spotlight, a light edge sweeping across surfaces, speed changes, handheld shake, objects morphing, new objects appearing, a person, flicker, text.

*Edit:* a keyframe on V3 only, 6.0 → 11.0, linear: Exposure -0.5 → 0, Temperature 0 → +6. The room warms as we travel, and the dome is out of frame, so nothing contradicts it.

### Shot 4
**SF4:** replace the cool-edge sentence (see Realism). **V4:** delete "warm gold lamplight slowly strengthens on her cheek". The rest is unchanged. Keep 5 s and slip the in-point to land the eyes opening at 12.5.

### Shot 5
**SF5′ (replaces SF5; refs P2, P1, N2, L1):** keep the SF5 text and replace "Frame left: empty dark space where a hand will enter" with:
> A woman's bare right hand already rests on the brass dial: thumb and index finger gripping the knurled dial from the left, the wrist and forearm entering from frame left; pale skin with faint freckles, short unpainted nails, five fingers clearly separated, no rings. The phone, if in frame, lies face-down, screen dark.

Remove "a hand" from its Avoid line. Lamp state: GOLD. **Gate: count the fingers before moving on.**

**EF5′ (replaces EF5; `seedream_v5_pro` edit, refs SF5′, P2):**
> Edit the first reference image. Keep the camera, framing, hand position, fingers and every object exactly the same. Change only two things: the dial and wrist are rotated a few degrees clockwise, the grip unchanged; and the dome is now lit from inside with a soft warm white glow, brightest at the bottom of the dome and fading upward, the brighter light lifting the wall behind, lighting her fingers and the engraved letters.

**V5′** · `duration: 4` · `start_image` SF5′ · `end_image` EF5′ · `image_references` P2, P1, N2 · use about 0.1–3.1 (slip so the turn lands at edit 14.9)
> Locked-off insert. The woman's hand already rests on the small knurled brass dial of the MORROW sunrise light: [PRODUCT]. At about half a second her thumb and index finger turn the dial a few degrees clockwise in one small, precise motion, then stay still. As it turns, the glow inside the frosted dome rises smoothly from warm gold to a soft warm white, brightest at the bottom of the dome and fading upward, and the engraved letters on the base catch the light. The hand never leaves the dial; nothing else moves. Fine film grain.
> Avoid: the hand entering or leaving, lifting, pressing instead of turning, extra or fused fingers, the dial moving position, the lamp moving, flicker, flash, warped engraving, text.

*Fallback:* SF5′ held 14.5–15.0, then a 0.4 s crossfade to EF5′ (14.9–15.3) with a continuous 100 → 101.5% scale across both. The click SFX sells the turn. A still hand on a 3 s insert is acceptable; a morphing hand is not.

### Shot 6
**SF6:** change "mid-step toward the tall sash window, two steps away" to *"one step from the tall sash window, her right hand rising toward the edge of the curtain"*, and "The heavy rust-brown linen curtain is closed" to *"…is closed, with the same narrow gap and its thin cool stripe."*

**EF6 (new, `gpt_image_2_6`, refs SF6, L1, L1W, N2):**
> Same camera position, lens and framing as the first reference image: behind Nell at shoulder height. Nell [NELL] now stands at the tall sash window, seen from behind, her right hand still holding the edge of the heavy rust-brown linen curtain, which is drawn open to the right and bunched at the right side of the window. The sash window is closed. Through the glass: full night, a cool-white LED street lamp on a post at second-floor height at the upper left of the view, a dark brick building opposite with every window unlit, no signs, no lettering, a blue-black sky with no hint of dawn. The cool blue-white street light rims her hair, shoulders and the window frame. Behind her the room is softly lit warm white by the MORROW lamp at the left edge of frame: [PRODUCT], lit from inside with a soft warm white glow, brightest at the bottom of the dome and fading upward. The bentwood chair with the navy coat at the right edge. [LIGHT RULE] [CINE STYLE]
> Avoid: her face visible, dawn sky, daylight, lit windows opposite, signs, text, watermark, a second lamp.

**V6** · `duration: 5` · `start_image` SF6 · `end_image` EF6 · `image_references` L1W, N2, P2 · use 0.0–5.0 (slip so the pull completes at edit 19.0)
> The camera follows gently behind her at shoulder height. Nell takes one barefoot step to the window, takes the edge of the heavy rust-brown linen curtain in her right hand and draws it open to the right in one steady pull; the heavy linen slides along the thin black rail and bunches at the side. Through the closed glass: full night, the cool-white LED street lamp at the upper left of the view, the dark brick building opposite with every window unlit. The cool light rims her hair and shoulders. She stops, keeps hold of the curtain edge and looks out, still. Behind her the room keeps its warm white glow. Natural gait, real weight, fine film grain.
> Avoid: dawn sky, daylight, lit windows opposite, her turning to camera, stretching, the rail breaking, a second curtain, extra limbs, flicker, text.

*Fallback (cut on action):* **6a** 17.5–18.9: V6 from SF6 only, she steps and grips the curtain (cut before the pull). **6b** 18.9–22.5: EF6 as a locked clip (Seedance from EF6, prompt "she stands still holding the curtain, slow breathing, nothing else moves") or as a still with a 1% push. The pull happens across the cut; the rail swish at 19.0 sells it.

### Shot 7
**SF7:** "just beside the open window" → *"just beside the uncovered window (the sash closed)"*. Add P2 to the V7 refs.

**V7** · `duration: 5` · `start_image` SF7 · `image_references` N1, N2, L1W, P2 · use 0.0–3.5
> Locked-off medium close-up. She looks out at the dark street, cool street light on one side of her face, warm room light on the other. At about one and a half seconds a small, dry, private smile at the corner of her mouth, not to the camera. At about two and a half seconds she draws the curtain closed with the hand that is holding it, the linen sliding across the window in one steady movement; as it covers the glass the cool light slides off her face and she is lit only by the warm room. She stays where she is. Same face, freckles, mole and hair throughout. Fine film grain, natural skin.
> Avoid: big smile, teeth, laughing, looking at the camera, the curtain moving by itself, walking away, face changing identity, extra fingers, flicker, text.

*Fallback:* replace the draw with *"at about two and a half seconds she turns her face from the window toward the warm room; the cool light leaves her face"*. The curtain swish plays off-screen at 25.0, and shot 8's background shows it closed.

### Shot 8
**SF8:** add *"the phone, if in frame, face-down, screen dark"*. Run V8 **and** the still fallback, then pick on engraving stability (see Product consistency).

---

## 5. Revised edit and sound timeline (the changes only)

| Time | Change |
|---|---|
| 0.0 → 4.2 | "06:00" hard in at 0.0 (no fade), held across the 2.5 cut, fade out 0.3 s |
| 3.0–5.6 | ~~"London sunrise: 08:04"~~ removed here |
| 6.0 → 11.0 | V3 grade keyframe: Exposure -0.5 → 0, Temperature 0 → +6 |
| 6.0 → 19.0 | Music segment A (in-point chosen so a note hits 6.0 and the phrase peak hits 15.0) |
| 17.6–18.4 | Footsteps: 1–2 steps (was 3–4 to 18.8) |
| 19.0 | Music cut (-30 dB, 4 frames) + rail swish (unchanged) |
| 19.0–25.0 | Exterior **through closed glass**, muffled, about 6 dB under the previous plan; no air tone |
| **19.6 → 22.2** | **"London sunrise: 08:04"** (sans, same style and position as "06:30", y 1250; check that it does not sit on her head in the EF6 frame, and move it to y 1150 if it does) |
| 26.0 → 30.0 | Music segment B = the track's own final chord |
| Project | 24 fps project and export |

Text check after the changes: "06:00" 4.2 s · "06:30" 1.6 s · "London sunrise: 08:04" 2.6 s · end line 3.6 s. All ≥1.2 s and ≤7 words, all inside 14–80% of frame height.

---

## 6. Lessons-learned regression check (on paper)

| Lesson | Status |
|---|---|
| §1 Talking-head template | **Clear.** No talking head, 7 cuts plus one motivated move. |
| §2 Dead air / generator-length clips | **Clear.** Every clip has a "use" range; the film ends on the held end line and chord. |
| §3 Garbled speech | n/a (no VO). |
| §4 Product drift | **Mostly clear.** P1/P2 on every product shot; P2 was missing on V7 (fixed above). Engraving at 720p in motion is the residual risk (shot 8 fallback). |
| §5 AI-perfect settings | **Clear on paper.** Scuffs, the coat, the water ring, the unmade bed; light motivated by two sources. Watch L1 for showroom tidiness when it lands. |
| §6 Slow hook | **At risk** until the Hook fixes are applied (near-black frame 1, super fading in at 0.4). |
| §8 Process | **Clear.** One flagship, gated, max 2 re-rolls per shot. Keep it: no other concept renders until round 2 passes on inspected media. |

**Honesty:** no invented claims, no testimonial lines, status labels correct, fictional brand labelled. "London sunrise: 08:04" is sourced to F10 (solstice); swap it if the flight is outside late December.

**Distinctness:** only the flagship is under review this round. Against the other three scripts on paper it is distinct in message (night outside vs a lit inside) and story engine (light as protagonist, no VO).

## 7. Ranking
This round covered one item: **"The Curtain" is the strongest concept in the MORROW set and stays the flagship.** Verdict **REVISE**: apply fixes 1–11, render the start frames, and gate them. Round 2 reviews the rendered clips with frame sheets, scene cuts, loudness and the light-level comparison, every score marked `inspected`. That is the last review round allowed by lessons §8, so ship-or-cut decisions happen there.
