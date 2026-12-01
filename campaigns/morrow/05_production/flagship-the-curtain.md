# FLAGSHIP · "The Curtain" · 30 s · 9:16 · production package

**Status:** AWAITING RENDER (prompts, storyboard and edit plan final; nothing generated, nothing heard, nothing watched) · Visual & Video Production Specialist · 2026-11-30
> ⚠ **FICTIONAL BRAND, portfolio spec work.** Script: `04_scripts/scripts.md` §1 (approved). References: `05_production/references.md` (render P1, P2, N1, N2, L1, L1W first). All locked text blocks ([PRODUCT], [NELL], [ROOM], light states) are pasted in full below; do not paraphrase them.

**Rules for this film:** no VO; two light sources only (MORROW + the cool-white LED street lamp); camera locked or moving only because the light or Nell moves; all supers added in CapCut; no alarm sound; ends on the last meaningful frame.

---

## 1. Render plan (trial limits: one image + one video at a time)

| Step | Job | Model | Count |
|---|---|---|---|
| 1 | References P1 → P2 → N1 → N2 → L1 → L1W | see references.md | 6 images |
| 2 | Start frames SF1–SF8 + end frames EF3, EF5 | `gpt_image_2_6`, quality "medium", 2k, 9:16 | 10 images |
| 3 | **Inspect start frames** against P1/P2/N2/L1 before any video (product geometry, engraving, face, room layout) | lead producer | gate |
| 4 | Video V1–V8 | `seedance_2_0`, 720p, 9:16, `generate_audio: false` | 8 videos, 39 s generated for 30 s used |
| 5 | Frame sheets + cut check on every clip, re-roll failures (budget: max 2 re-rolls per shot) | sandbox | gate |
| 6 | Edit in CapCut (§6), export, loudness check | editor | n/a |

**Common video settings (all 8 shots)**
```
model: seedance_2_0
aspect_ratio: "9:16"
resolution: "720p"
mode: "std"            # if the trial refuses std, use "fast" (480p/720p only)
bitrate_mode: "high"
generate_audio: false  # all sound is designed in the edit
genre: "drama"
```
Seedance 2.0 allows max 9 images across `start_image` + `end_image` + `image_references`. Every shot below stays ≤6.

**Common start-frame settings**
```
model: gpt_image_2_6
aspect_ratio: "9:16"
quality: "medium"
resolution: "2k"
```

---

## 2. Shot list / storyboard

| # | Time (edit) | Shot size & lens | Camera move (motivation) | Action | Light | Continuity notes | Refs used |
|---|---|---|---|---|---|---|---|
| 1 | 0.0–2.5 | Extreme macro, 100 mm macro, f/2.8 feel | Locked; slight focus breathe (the light "wakes") | A single ember point low in the glass blooms upward | MORROW EMBER, first moment; everything else black | Dial and engraving out of frame or soft (no text to garble in the hook). Frame 1 already shows the ember point, not pure black | P1, P2 |
| 2 | 2.5–6.0 | Wide, low (knee height), 24 mm, from the door corner | Locked (stillness = it is still night) | Nell a shape under the duvet; tiny breathing movement | MORROW EMBER (small in frame); cool LED stripe through the curtain gap | Matches L1 exactly; Nell on the table side of the bed; coat on the chair, far right | L1, P2, N2 |
| 3 | 6.0–11.0 | Medium close, 50 mm, along the far wall at table height | Slow lateral truck right, **following the edge of the light** as it spreads outward from the lamp | Light edge passes the phone cable, the face-down book, the water glass (catches amber), then the wall, then the navy coat on the chair | EMBER → GOLD during the move | Order reversed from the script so the camera moves with the light (references.md decision 3). Duvet edge at frame left at the start | L1, P2, SF3, EF3 |
| 4 | 11.0–14.5 | Close-up, pillow height, 85 mm, 3/4 on her face | Locked (intimacy; nothing interrupts the waking) | Warm gold on her cheek; eyes open at 12.5, unstartled; one blink; she looks toward the lamp, not the camera | MORROW GOLD from frame right; blue fill very low from the curtain gap at frame left | Hair on the pillow as in N2 panel 5; T-shirt collar visible; same duvet | N1, N2, P2, L1 |
| 5 | 14.5–17.5 | Insert, 45° side, table height, 85 mm | Locked (the product is the hinge; let the light do the move) | Her right hand enters from frame left, finds the brass dial, turns it one notch right; dome swells GOLD → WHITE at 15.0; the engraving catches the light | GOLD → WHITE | Book, water glass, cable in the same positions as shot 3; sleeve-free forearm (T-shirt) | P1, P2, N2, SF5, EF5 |
| 6 | 17.5–22.5 | Medium, over-the-shoulder from behind, shoulder height, 35 mm | Handheld-steady follow 2 steps behind her (we go where she goes) | She walks 3–4 steps to the window; at 19.0 pulls the curtain open; full night outside; she stops | Room in MORROW WHITE behind/around her; after the pull, cool LED light hits her front and the window frame | Curtain opens to the right; lamp visible soft at frame left edge; chair + coat at frame right | L1W, N1, N2, P2 |
| 7 | 22.5–26.0 | Medium close, 50 mm, reverse: camera against the window wall looking back at her 3/4 face | Locked (hold on the decision) | Split face: cool blue-white street light on the window side, warm room light on the other; tiny dry smile at 24.0; at 25.0 she lets the curtain fall shut and the blue leaves her face | LED + MORROW WHITE → WHITE only | Background = the lit room (bed, lamp soft); same hair, T-shirt | N1, N2, L1W, P2 |
| 8 | 26.0–30.0 | Hero, table height, 65 mm | Very slow push-in (~3%) (the room settles; the light has won) | Nothing moves but the light's gentle life | MORROW WHITE; room soft behind (coat, chair, unmade bed) | Lamp in the lower-middle of frame, top 45% kept calm for the end line; engraving must be legible | P1, P2, L1W |

**Total:** 7 cuts + one motivated move (shot 3). Text holds: 06:00 = 1.9 s, London sunrise = 2.6 s, 06:30 = 1.6 s, end line = 3.6 s.

---

## 3. Shot prompts

### Shot 1 · 0.0–2.5 · "Ember wakes"

**SF1 start frame** · refs: `image_references` P2, P1
> Extreme macro photograph in an almost completely dark bedroom at night. The frame is filled by the lower curve of the frosted glass dome of the MORROW sunrise light: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It is lit from inside with a dim deep amber ember glow, brightest at the bottom of the dome and fading upward, the top of the dome still almost dark; this is the very first moment of the glow, a single small ember point low inside the glass, the rest of the glass barely visible as a faint satin texture. Only a sliver of the walnut base edge at the bottom of the frame, out of focus, no engraving visible. Surroundings pure deep blue-black. 100 mm macro lens, very shallow depth of field, fine film grain, true frosted-glass micro-texture. Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: extra dials or buttons, any screen on the lamp, a visible power cable from the lamp, light rays, sparkles, captions, watermarks, any text.

**V1 video** · `duration: 4` · `start_image` SF1 · `image_references` P2 · use clip 0.0–2.5
> Locked-off extreme macro on the frosted glass dome of the MORROW sunrise light: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. The single ember point inside the glass blooms slowly and steadily for the whole shot: the deep amber glow spreads outward and upward through the frosted glass, always brightest at the bottom of the dome and fading upward. A slight, natural focus breathe as the light grows. Nothing else moves. Dark room, no other light. Real frosted-glass texture, fine film grain.
> Avoid: flicker, pulsing, sparkles, light rays, the glass changing shape, camera shake, text.

---

### Shot 2 · 2.5–6.0 · "It is still night"

**SF2 start frame** · refs: L1, P2, P1, N2
> Recreate the bedroom from the first reference image exactly: same camera position (knee height in the near right corner by the door, wide 24 mm lens), same framing, same objects. The room: a small one-bed London flat bedroom, about 3 by 3.5 metres, off-white walls with faint scuffs, worn honey-coloured floorboards with a small faded rug; a double bed with a rumpled oatmeal linen duvet and two creased white pillows, headboard against the left wall; beside the head of the bed, on the window side, a simple pale oak bedside table holding the MORROW lamp, a half-full water glass, a paperback book face-down and a phone with a white charging cable trailing off the table edge; one tall sash window in the far wall with a single heavy rust-brown linen curtain on a thin black metal rail, the curtain closed with a narrow gap; outside, a cool-white LED street lamp on a post at second-floor height and a dark brick building opposite with every window unlit; a bentwood chair in the far right corner with a navy wool coat thrown over its back; a white radiator under the window.
> Now Nell is asleep in the bed on the side nearest the bedside table, only a shape under the duvet with a little dark brown hair on the pillow, face turned away and not visible (Nell, a woman in her early 30s, pale skin with faint freckles across the nose and cheeks, a small mole on her left cheekbone, slightly uneven dark eyebrows, a straight nose with a small bump on the bridge, tired grey-green eyes, dark brown hair just past the shoulders with a grown-out fringe, loose and slightly tangled from sleep; no makeup; wearing a faded sage-green oversized cotton T-shirt with a slightly stretched crew neck and navy-and-white striped cotton pyjama trousers; no jewellery).
> The lamp is the MORROW sunrise light: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It is lit from inside with a dim deep amber ember glow, brightest at the bottom of the dome and fading upward, the top of the dome still almost dark. Small in frame, the only warm light. A thin cool blue-white stripe of street light through the curtain gap.
> The only light sources are the MORROW lamp and the cool-white street lamp outside the window. No other lamps, no ceiling light, no moonlight, no daylight, no golden-hour light. Photographed on a 35 mm cinema camera, natural fine film grain, low-key night exposure with deep blue-black shadows, slightly imperfect real-world surfaces. Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: visible face, a second lamp, warped or misspelled engraving, any screen on the lamp, a visible power cable from the lamp, text, watermark.

**V2 video** · `duration: 4` · `start_image` SF2 · `image_references` L1, P2, N2 · use clip 0.2–3.7
> Locked-off wide shot of a dark bedroom at night, camera does not move. A woman sleeps under an oatmeal linen duvet; the duvet rises and falls very slightly with slow breathing. On the bedside table the MORROW sunrise light: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It glows a dim deep amber ember, brightest at the bottom of the dome and fading upward, growing almost imperceptibly brighter. Outside the window the cool-white street lamp is steady; the building opposite stays dark. No other movement, no other light.
> Avoid: camera movement, the person waking or turning, flicker, headlights sweeping the ceiling, text.

---

### Shot 3 · 6.0–11.0 · "The light gets the room ready"

**SF3 start frame** · refs: L1, P2, P1
> Medium close shot at bedside-table height, 50 mm lens, side-on to the far wall of the bedroom from the first reference image. Frame left: the edge of the oatmeal linen duvet. Center-left: the simple pale oak bedside table with the MORROW sunrise light at the left edge of frame: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It is lit from inside with a dim deep amber ember glow, brightest at the bottom of the dome and fading upward, the top of the dome still almost dark. On the table: a phone with a white charging cable trailing off the table edge, a paperback book face-down, a half-full water glass; the amber light is just reaching them, a soft edge of light on the off-white wall behind, beyond it deep blue-black darkness.
> The only light sources are the MORROW lamp and the cool-white street lamp outside the window. Photographed on a 35 mm cinema camera, natural fine film grain, shallow depth of field, low-key night exposure, slightly imperfect real-world surfaces (a water ring on the oak, a creased book spine). Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: a person, a second lamp, warped or misspelled engraving, any screen on the lamp, a visible power cable from the lamp, text, watermark.

**EF3 end frame** · refs: SF3, L1, P2
> Same camera height, lens and light direction as the first reference image, but the camera has travelled about 1.5 metres to the right along the far wall. Now in frame: the white radiator under the curtained window at frame left, the heavy rust-brown linen curtain closed, and in the far right corner the bentwood chair with a navy wool coat thrown over its back, now caught in warm gold light from the lamp off screen to the left; the light falls off toward the right edge of frame. A thin cool blue-white stripe of street light through the curtain gap. The only light sources are the MORROW lamp (off screen left) and the cool-white street lamp outside the window. Photographed on a 35 mm cinema camera, natural fine film grain, shallow depth of field, low-key night exposure. Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: a person, a second lamp, text, watermark, daylight.

**V3 video** · `duration: 6` · `start_image` SF3 · `end_image` EF3 · `image_references` L1, P2 · use clip 0.5–5.5
> One continuous slow lateral tracking shot to the right along the bedroom's far wall at bedside-table height, smooth dolly, constant speed. The camera follows the leading edge of the lamp's light as it spreads outward across the room: first the phone cable and the face-down book, then the water glass catches a warm amber highlight, then the bare wall, the radiator and the closed curtain, and finally the navy wool coat on the chair. During the move the lamp's light shifts from dim deep amber to warm gold and grows stronger. The lamp is the MORROW sunrise light: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable; it leaves frame left early in the move. Objects stay rigid and in place. Fine film grain, low-key.
> Avoid: speed changes, handheld shake, objects morphing, new objects appearing, a person, flicker, text.
> **Fallback** if the start/end interpolation morphs objects: re-run with `start_image` SF3 only and keep the same prompt.

---

### Shot 4 · 11.0–14.5 · "Woken by light, not noise"

**SF4 start frame** · refs: N1, N2, P2, L1
> Close-up at pillow height, 85 mm lens, three-quarter view of Nell asleep on her side on a creased white pillow, facing toward the bedside lamp just off screen right. Nell, a woman in her early 30s, pale skin with faint freckles across the nose and cheeks, a small mole on her left cheekbone, slightly uneven dark eyebrows, a straight nose with a small bump on the bridge, tired grey-green eyes, dark brown hair just past the shoulders with a grown-out fringe, loose and slightly tangled from sleep; no makeup; wearing a faded sage-green oversized cotton T-shirt with a slightly stretched crew neck and navy-and-white striped cotton pyjama trousers; no jewellery. Eyes closed, mouth relaxed, the oatmeal linen duvet pulled up to her jaw, the stretched T-shirt collar just visible. Warm gold light from the lamp off screen right falls across her cheek, nose and eyelid; the far side of her face falls into deep blue-black with a very faint cool edge from the street light through the curtain gap behind her.
> Photographed on a 35 mm cinema camera, natural fine film grain, shallow depth of field, true-to-life skin texture with pores and fine lines, freckles, faint under-eye shadows, a crease from the pillow, flyaway hairs. Low-key. Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: beauty retouching, plastic skin, makeup, golden-hour sunlight, a second light source, text, watermark.

**V4 video** · `duration: 5` · `start_image` SF4 · `image_references` N1, N2, P2 · use clip so that the eyes open at edit 12.5 (target: open at clip 1.5, use 0.0–3.5)
> Locked-off close-up, the camera does not move. Nell sleeps on her side; warm gold lamplight slowly strengthens on her cheek. After about one and a half seconds her eyes open slowly and calmly, unstartled, no gasp, no jolt. She blinks once, naturally, and her gaze moves toward the warm light just off screen right; she does not look at the camera. Her face stays relaxed, a tiny breath. Same face, freckles, mole and hair throughout. Natural skin texture, fine film grain, low-key light from the lamp only.
> Avoid: smiling, stretching, sitting up, looking at the camera, eye-blink flutter, face changing identity, extra fingers, flicker, text.

---

### Shot 5 · 14.5–17.5 · "The only interaction"

**SF5 start frame** · refs: P2, P1, L1
> Insert shot at bedside-table height, 85 mm lens, 45 degrees from the front-right of the MORROW sunrise light on the simple pale oak bedside table, so the brass dial and the engraving face the camera: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It is lit from inside with a warm gold glow, brightest at the bottom of the dome and fading upward. In soft focus behind it: the face-down paperback and the half-full water glass. Frame left: empty dark space where a hand will enter. Deep blue-black background. Photographed on a 35 mm cinema camera, natural fine film grain, shallow depth of field. Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: a hand, extra dials or buttons, any screen on the lamp, a visible power cable from the lamp, warped or misspelled engraving, text, watermark.

**EF5 end frame** · refs: SF5, P2, P1, N2
> Same camera, lens, framing and objects as the first reference image. Now a woman's bare right forearm and hand reach in from frame left; her thumb and index finger rest on the knurled brass dial, having just turned it (pale skin with faint freckles, short unpainted nails, five fingers clearly separated, no jewellery). The MORROW sunrise light: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It is now lit from inside with a soft warm white glow, brightest at the bottom of the dome and fading upward; the brighter light lifts the wall behind and lights her fingers and the engraved letters.
> Avoid: extra or fused fingers, warped or misspelled engraving, extra dials or buttons, any screen on the lamp, a visible power cable from the lamp, rings, text, watermark.

**V5 video** · `duration: 4` · `start_image` SF5 · `end_image` EF5 · `image_references` P2, N2 · use clip 0.0–3.0 (dial turn lands at ~0.4, swell at 0.5)
> Locked-off insert. A woman's bare right hand enters from frame left, finds the small knurled brass dial on the front of the walnut base and turns it one small notch to the right with thumb and index finger, a precise, unhurried movement. As the dial turns, the frosted glass dome swells smoothly from warm gold to a soft warm white glow, brightest at the bottom of the dome and fading upward, and the engraved letters on the base catch the light. The lamp is the MORROW sunrise light: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. The hand then rests on the dial. Fine film grain.
> Avoid: extra or fused fingers, the dial moving position, the lamp moving, pressing instead of turning, flicker, flash, warped engraving, text.

---

### Shot 6 · 17.5–22.5 · "The curtain"

**SF6 start frame** · refs: L1W, N1, N2, P2
> Medium shot from behind Nell at shoulder height, 35 mm lens, inside the bedroom from the reference image, now softly lit in warm white by the MORROW lamp. Nell, a woman in her early 30s, pale skin with faint freckles across the nose and cheeks, a small mole on her left cheekbone, slightly uneven dark eyebrows, a straight nose with a small bump on the bridge, tired grey-green eyes, dark brown hair just past the shoulders with a grown-out fringe, loose and slightly tangled from sleep; no makeup; wearing a faded sage-green oversized cotton T-shirt with a slightly stretched crew neck and navy-and-white striped cotton pyjama trousers; no jewellery. She has just got out of bed and is mid-step toward the tall sash window, two steps away, seen from behind; her hair messy at the back. The heavy rust-brown linen curtain is closed. At the left edge of frame, soft, the bedside table with the MORROW sunrise light: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It is lit from inside with a soft warm white glow, brightest at the bottom of the dome and fading upward. At right, the bentwood chair with the navy wool coat. Her shadow falls toward the window.
> The only light sources are the MORROW lamp and the cool-white street lamp outside the window. Photographed on a 35 mm cinema camera, natural fine film grain, shallow depth of field, slightly imperfect real-world surfaces. Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: her face visible, daylight behind the curtain, ceiling light, a second lamp, text, watermark.

**V6 video** · `duration: 6` · `start_image` SF6 · `image_references` L1W, N2, P2 · use clip 0.0–5.0 (curtain pull must land at clip 1.5 = edit 19.0; slip the in-point if it lands later)
> The camera follows two steps behind the woman at shoulder height, gently, as she walks barefoot across the warmly lit bedroom to the window (three short steps). At about one and a half seconds she takes the edge of the heavy rust-brown linen curtain and pulls it open to the right in one decisive movement. Outside is full night: a cool-white LED street lamp on a post, a dark brick building opposite with every window unlit, no hint of dawn in the sky. The cool blue-white street light falls across her front and the window frame. She stops and stands still, looking out. Behind her the room keeps its warm white glow from the lamp at frame left. Natural gait, real weight, fine film grain.
> Avoid: dawn sky, sunrise, daylight, lit windows opposite, her turning to camera, stretching, curtain rail breaking, extra limbs, flicker, text.

---

### Shot 7 · 22.5–26.0 · "She chooses the inside morning"

**SF7 start frame** · refs: N1, N2, L1W, P2
> Medium close-up, 50 mm lens, the camera placed against the window wall just beside the open window, looking back into the room at Nell's three-quarter face as she looks out of the window past the camera. Nell, a woman in her early 30s, pale skin with faint freckles across the nose and cheeks, a small mole on her left cheekbone, slightly uneven dark eyebrows, a straight nose with a small bump on the bridge, tired grey-green eyes, dark brown hair just past the shoulders with a grown-out fringe, loose and slightly tangled from sleep; no makeup; wearing a faded sage-green oversized cotton T-shirt with a slightly stretched crew neck and navy-and-white striped cotton pyjama trousers; no jewellery. Her hand holds the edge of the rust-brown linen curtain, pulled open. Split light: the side of her face toward the window is lit cool blue-white by the street lamp outside, the other side and her hair are rimmed warm by the lamplit room behind her. Behind her, soft and out of focus: the warmly lit bedroom, the unmade bed, and the small glowing MORROW lamp on the bedside table. Neutral, sleepy expression, mouth closed.
> Photographed on a 35 mm cinema camera, natural fine film grain, shallow depth of field, true-to-life skin texture with pores and fine lines, freckles, faint under-eye shadows. Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: beauty retouching, looking into the lens, daylight, a third light source, extra fingers, text, watermark.

**V7 video** · `duration: 5` · `start_image` SF7 · `image_references` N1, N2, L1W · use clip 0.0–3.5 (smile at ~1.5 = edit 24.0, curtain falls at ~2.5 = edit 25.0)
> Locked-off medium close-up. She looks out at the dark street for a moment, the cool street light on one side of her face and warm room light on the other. At about one and a half seconds a small, dry, private smile, barely there, at the corner of her mouth; not to the camera. At about two and a half seconds she lets go of the curtain edge and the heavy linen falls shut across the window; the cool blue light slides off her face and she is lit only by the warm room. She stays where she is. Same face, freckles, mole and hair throughout. Fine film grain, natural skin.
> Avoid: big smile, teeth, laughing, looking at the camera, walking away, face changing identity, extra fingers, flicker, text.

---

### Shot 8 · 26.0–30.0 · "Hero"

**SF8 start frame** · refs: P2, P1, L1W
> Hero shot at bedside-table height, 65 mm lens, front view turned slightly to the right so the brass dial and the engraving face the camera. The MORROW sunrise light stands on the simple pale oak bedside table: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It is lit from inside with a soft warm white glow, brightest at the bottom of the dome and fading upward; a soft warm pool on the oak, the engraved letters crisp and readable. The lamp sits in the lower-middle of a vertical frame (its base at about 72% of the frame height); the top 45% of the frame is calm, softly lit wall and out-of-focus room: the unmade oatmeal duvet, the bentwood chair with the navy coat, the closed rust-brown curtain, all warm and soft. Beside the lamp, slightly out of focus: the half-full water glass and the face-down paperback.
> The only light source is the MORROW lamp. Photographed on a 35 mm cinema camera, natural fine film grain, shallow depth of field, slightly imperfect real-world surfaces. Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: extra dials or buttons, any screen on the lamp, a visible power cable from the lamp, a second lamp, warped or misspelled engraving, text other than the engraving, watermark, a person.

**V8 video** · `duration: 5` · `start_image` SF8 · `image_references` P2, P1 · use clip 0.5–4.5
> A very slow, steady push-in toward the lamp, about three percent over the whole shot, perfectly smooth. The MORROW sunrise light: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It glows a steady soft warm white, brightest at the bottom of the dome and fading upward. Nothing else moves; the room behind stays soft and warm. Fine film grain.
> Avoid: the lamp changing shape, engraving warping, flicker, rack focus, people, text.
> **Fallback** if the engraving warps in motion: use SF8 as a still in CapCut with a keyframed scale 100% → 103% over 4.0 s.

---

## 4. Camera, light and continuity notes
- **Light progression is the continuity spine:** EMBER (1–2) → EMBER→GOLD (3) → GOLD (4) → GOLD→WHITE at 15.0 (5) → WHITE (6–8). A shot must never be brighter than the next one before 15.0. The reviewer checks the dome level shot to shot on a frame sheet.
- **Street lamp:** cool white, steady, always outside the window at the same position (upper left of the window from the room). It is never visible inside the room except as the curtain-gap stripe (1–5) and on Nell's face (6–7).
- **Screen direction:** the lamp is always on the bed's table side; Nell looks toward frame right to find the light in shot 4, her hand enters from frame left in shot 5, the curtain opens to the right in shot 6. Shot 7 reverses the axis on purpose (we cross to the window wall); her eyeline goes out past camera.
- **Nell:** hair, T-shirt and freckles checked against N2 in shots 4, 6, 7. No jewellery in shot 5 (hand).
- **Product:** P1/P2 attached to every product shot; the [PRODUCT] string is identical in every prompt above. Engraving must be legible in shots 5 and 8; in 1–3 it can be soft.
- **Cut logic:** 1→2 from macro to geography; 2→3 the light starts to travel (music in); 3→4 the light reaches her; 4→5 she reaches back; 5→6 action continues (stands, walks); 6→7 reverse on the reveal; 7→8 cut on the curtain closing (the blue leaves the frame, the room takes over).

---

## 5. Sound

**Music:** licensed felt piano, sparse single notes, intimate, no percussion. **60 BPM**, 4/4 (1 beat = 1.0 s, so cuts at 6.0, 11.0 and 26.0 land on beats; 14.5, 17.5 and 22.5 on half-beats). Library search terms: "felt piano minimal sparse intimate 60 bpm", "solo soft piano lullaby night". Sources: Artlist, Epidemic Sound, Meta Sound Collection (commercial licence required; record the track ID and licence in the INDEX). No music is generated.

**Cue sheet (seconds)**

| Time | Cue | Note |
|---|---|---|
| 0.0 | Room tone bed in (−40 LUFS short-term, a quiet flat at night) | No music, the quiet is the hook |
| 0.2 | SFX radiator tick #1 | Dry, close |
| 1.6 | SFX radiator tick #2 | |
| 1.8 | SFX faint distant car swish | Very low, panned 30% left |
| 4.5 | SFX far-off bus passing | Low, slow pass L→R |
| **6.0** | **Music in**: first piano note on the cut | The light starts to travel |
| 9.5 | SFX soft cloth rustle (Nell shifts) | Under the piano |
| 11.0 | Piano note on the cut | |
| 12.0–13.0 | **No new notes** (let the last note decay) | Eyes open at 12.5 in near-silence. No alarm |
| 14.9 | SFX knurled dial click, small and dry | Up front, −14 dBFS peak |
| **15.0** | **Piano swell** (a sustained chord / pedal bloom) | On the GOLD → WHITE swell |
| 17.6–18.8 | SFX bare feet on floorboards, 3–4 steps, one creak | |
| **19.0** | **Music cuts to near-silence** (−30 dB in 4 frames) + SFX curtain-rail swish (metal rings on a rail + heavy linen) | The reveal |
| 19.0–25.0 | SFX exterior bed: distant city hum, faint traffic, cold air tone | Window opened to the street |
| 25.0 | SFX softer curtain swish; exterior bed cuts with it | Back inside |
| 25.0–26.0 | Room tone only | One breath of quiet |
| **26.0** | **Piano resolves**: held chord on the cut to the hero | Decays naturally to 30.0; no fade to silence before the end |
| 30.0 | End | Last frame = held chord tail + end line |

**Ducking / levels:** no VO, so no speech ducking. Music sits at about −20 LUFS short-term under SFX; duck music −6 dB for 0.3 s around the dial click (14.8–15.0) so the click reads before the swell. Final mix: −14 LUFS integrated, true peak ≤ −1 dBTP. Check with `ffmpeg -af ebur128` after export.

**SFX sources:** licensed library (Epidemic / Artlist SFX / Meta Sound Collection). Native AI audio is off (`generate_audio: false`) on every shot.

---

## 6. CapCut edit instructions

**Project:** ratio 9:16, 1080×1920, 30 fps. Import V1–V8 (720p; CapCut scales them to fill 1080×1920). Paid upscale on Higgsfield is **not** in the trial and needs user authorisation; if not authorised, add Adjust → Sharpen +10 on the adjustment layer only.

**Track layout**
| Track | Content |
|---|---|
| V1 | Shots 1–8, hard cuts, edit times as in §2 |
| Adjustment layer (over V1, 0–30 s) | Global grade + film grain |
| T1 | Supers (timecodes) |
| T2 | End line + wordmark |
| A1 | Music |
| A2 | SFX (one-shots) |
| A3 | Ambience beds (room tone 0–19 and 25–30, exterior 19–25) |

**Cut points (s):** 2.5 · 6.0 · 11.0 · 14.5 · 17.5 · 22.5 · 26.0 · end 30.0. In-points per shot in §3 ("use clip …"). Action anchors to hit exactly: eyes open 12.5, dial turn 14.9/swell 15.0, curtain pull 19.0, smile 24.0, curtain fall 25.0. Slip each clip's in-point to land these; never retime to hit them.

**Transitions:** none. All hard cuts. The story is carried by the light changing level between shots; dissolves would blur the light steps and read as "AI montage". The one transition-like moment (7→8) is a cut on the curtain closing, which is motivated by the action.

**Speed ramps:** none. If V3's track feels fast, slow the whole clip to 90% (uniform, Smooth slow-mo off) and re-trim to 5.0 s. Do not ramp; the move must feel like a dolly.

**Color (adjustment layer):** Temperature −5 (keeps night blue, the lamp stays warm because it is a highlight), Contrast +6, Highlights −12 (protect the dome from clipping), Shadows +4 (no crushed blacks; the room must read), Saturation −6, Vignette 8 (subtle), Film grain effect at low strength (~15). Shot match before the global layer: shots 6–8 may come out warmer and brighter; match the white-balance of the dome across 5–8 so WHITE looks the same. Target palette: shadows toward night blue-black #12161F, the glow between ember #C2551F and dawn gold #E8A64A, never pure white clipping on the dome.

**Text style**
- Fonts: headline serif = Fraunces if imported (CapCut desktop: system fonts), else the closest refined serif in your CapCut library (check on device; do not use a decorative or condensed serif). Sans = Inter if available, else the cleanest neutral grotesk.
- Colour: linen #F3ECE2 at 92% opacity. No outline, no box. Shadow: black, 25% opacity, blur 6, distance 0 (legibility over grain without looking like a sticker).
- Safe zone (1080×1920): text only between y = 269 px (14%) and y = 1536 px (80%), and between x = 90 px and x = 990 px. Nothing in the bottom 384 px.

| Super | Time in → out | Font / size | Position (center) | Animation |
|---|---|---|---|---|
| "06:00" | 0.4 → 2.3 | Sans Regular, tabular figures, letter-spacing +8%, cap height ≈ 40 px | x 540, y 1250 (65%) | Fade in 0.3 s, fade out 0.3 s |
| "London sunrise: 08:04" | 3.0 → 5.6 | Sans Regular, cap height ≈ 36 px, +4% tracking | x 540, y 1250 (65%) over the dark floor area | Fade 0.3 / 0.3 |
| "06:30" | 11.6 → 13.2 | Same as "06:00" | x 540, y 1250 | Fade 0.3 / 0.3 |
| "Morning shows up before you do." | 26.4 → 30.0 | Serif Regular, cap height ≈ 52 px, 2 lines: "Morning shows up / before you do.", line spacing 1.15, centered | x 540, y 660 (34%) over the calm top area of shot 8 | Fade in 0.5 s, hold to the last frame |
| "MORROW" wordmark | 27.2 → 30.0 | Sans Light, uppercase, tracking +300 (echoes the engraving), cap height ≈ 28 px, dawn gold #E8A64A at 90% | x 540, y 800 (42%) | Fade in 0.4 s, hold |

All supers ≤7 words and held ≥1.2 s (checked: 1.9 / 2.6 / 1.6 / 3.6 s). The flagship has no speech, so no captions/SRT are needed.

**Export:** 1080×1920, 30 fps, H.264, bitrate "Higher" (or custom 16–20 Mbps), AAC 48 kHz 320 kbps. Note: Seedance clips are likely 24 fps; CapCut will repeat frames at 30 fps, which can make the slow track in shot 3 judder slightly. Inspect shot 3 in the export; if it judders, also export a 24 fps master and let the lead producer choose.

**Post-export checks (lead producer, sandbox):** frame sheet (product + face consistency), scene cuts at 2.5/6/11/14.5/17.5/22.5/26, loudness −14 LUFS ±1, last 0.5 s not empty. Then run `studio/quality-checklist.md` with every item marked `inspected`.
