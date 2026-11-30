# MORROW: reference assets (render these before any shot)

**Status:** AWAITING RENDER (prompts final, nothing generated) · Visual & Video Production Specialist · 2026-11-30
> ⚠ **FICTIONAL BRAND, portfolio spec work.** Product design from `00_brief/product-facts.md` (canonical). Casting, location and light rules from `00_brief/decisions-log.md`.

**Where this runs:** Claude chat with the user's Higgsfield trial (one image job at a time). Nothing here runs from Claude Code. Parameter names were checked with `models_explore` on 2026-11-30:
- `gpt_image_2_6`: `quality` (use `"medium"`), `resolution` (`"2k"`), `aspect_ratio` (has `4:5`, `9:16`, `1:1`, `3:4`), `medias[].role = "image_references"` (max 16).
- `nano_banana_pro`: `resolution` (`"2k"`), `aspect_ratio` (has `4:5`, `9:16`), `image_references` (max 14).
- `seedream_v5_pro` (Seedream 5.0 Pro): `resolution` (`"2k"` max), `aspect_ratio` (**no 4:5**; has `16:9`, `9:16`, `3:4`, `1:1`), `is_inpaint`, `image_references` (max 10). Instruction-based editing; the right tool for "change only X" passes and for character sheets.
- `seedance_2_0`: `duration` 4–15 (whole s), `resolution` (`"720p"`), `mode` (`"std"`, fallback `"fast"` if the trial refuses std), `bitrate_mode` (`"high"`), `generate_audio` (bool), `aspect_ratio` `"9:16"`, `medias` roles `start_image`, `end_image`, `image_references` (**max 9 images across all three**), `audio_references`.

---

## 0. Locked text blocks (paste word-for-word; never paraphrase)

Every later prompt that contains these elements uses these exact strings. The reviewer diffs prompts against this section.

**[PRODUCT]** (canonical, from product-facts.md)
> a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable

**[LIGHT STATES]** (from product-facts "Glow" line; one per frame)
- **OFF:** `the glass dome is unlit, milky white`
- **EMBER:** `lit from inside with a dim deep amber ember glow, brightest at the bottom of the dome and fading upward, the top of the dome still almost dark`
- **GOLD:** `lit from inside with a warm gold glow, brightest at the bottom of the dome and fading upward`
- **WHITE:** `lit from inside with a soft warm white glow, brightest at the bottom of the dome and fading upward`

**[NELL]**
> Nell, a woman in her early 30s, pale skin with faint freckles across the nose and cheeks, a small mole on her left cheekbone, slightly uneven dark eyebrows, a straight nose with a small bump on the bridge, tired grey-green eyes, dark brown hair just past the shoulders with a grown-out fringe, loose and slightly tangled from sleep; no makeup; wearing a faded sage-green oversized cotton T-shirt with a slightly stretched crew neck and navy-and-white striped cotton pyjama trousers; no jewellery

**[ROOM]**
> a small one-bed London flat bedroom, about 3 by 3.5 metres, off-white walls with faint scuffs, worn honey-coloured floorboards with a small faded rug; a double bed with a rumpled oatmeal linen duvet and two creased white pillows, headboard against the left wall; beside the head of the bed, on the window side, a simple pale oak bedside table holding the MORROW lamp, a half-full water glass, a paperback book face-down and a phone with a white charging cable trailing off the table edge; one tall sash window in the far wall with a single heavy rust-brown linen curtain on a thin black metal rail, the curtain closed with a narrow gap; outside, a cool-white LED street lamp on a post at second-floor height and a dark brick building opposite with every window unlit; a bentwood chair in the far right corner with a navy wool coat thrown over its back; a white radiator under the window

**[LIGHT RULE]** (A and C videos, decisions-log 2026-11-30)
> The only light sources are the MORROW lamp and the cool-white street lamp outside the window. No other lamps, no ceiling light, no moonlight, no daylight, no golden-hour light.

**[CINE STYLE]**
> Photographed on a 35 mm cinema camera, natural fine film grain, shallow depth of field, true-to-life skin texture with pores and fine lines, low-key night exposure with deep blue-black shadows, slightly imperfect real-world surfaces. Not glossy, not CGI, no bloom halos, no lens flares, no haze.

**[NEGATIVES]**
> Avoid: extra or fused fingers, warped or misspelled engraving, extra dials or buttons, any screen on the lamp, a visible power cable from the lamp, a second lamp, captions, subtitles, watermarks, any text other than the engraved MORROW.

### Production decisions taken here (flag for decisions-log; the lead producer confirms)
1. **Street lamp = cool-white LED, not sodium.** The scripts say "sodium street lamp" but also "street-lamp blue" on Nell's face (flagship shot 7). Sodium light is orange and would merge with the ember glow; the night-blue vs ember contrast is the whole palette. Modern London street lighting is largely white LED, so this is also plausible.
2. **Bedside table = pale oak, not walnut.** On a walnut table the oiled walnut base, the engraving and the dial lose their silhouette (worst in the top-down Subtraction shots). Pale oak keeps the base readable. If the CD insists on walnut, use a darker stain on the table and add a rim light, and expect more re-rolls.
3. **Flagship shot 3 track order is reversed** (nightstand items → coat on the chair) so the camera moves *with* the light edge spreading outward from the lamp. Same objects, same timing.

---

## 1. Render order and acceptance gate

| ID | Asset | Model | Depends on | Gate before moving on |
|---|---|---|---|---|
| P1 | Product hero, unlit | `gpt_image_2_6` | n/a | Dome/base proportion ≈ 14:11 + 3 cm base; dial right of center; MORROW engraving spelled correctly and small; no cable/screen/buttons |
| P2 | Product hero, lit (GOLD) | `gpt_image_2_6` (edit of P1) | P1 | Identical geometry and camera to P1; glow brightest at bottom, fading upward |
| N1 | Nell portrait (identity anchor) | `gpt_image_2_6` | n/a | Specific, not model-perfect: freckles, mole, uneven brows, nose bump visible; real skin |
| N2 | Nell character sheet | `seedream_v5_pro` | N1 | Same face in all panels; wardrobe matches [NELL]; hands have 5 fingers |
| L1 | Bedroom plate, night, MORROW at EMBER | `gpt_image_2_6` | P2 | Layout matches [ROOM]; only two light sources; street lamp cool white |
| L1W | Bedroom plate, MORROW at WHITE (same room, same camera) | `seedream_v5_pro` (edit of L1) | L1 | Nothing moved except the lamp level and the light it throws |

If P1 fails on the engraving twice, re-run once on `nano_banana_pro` (strong text rendering) with the same prompt; keep whichever is correct and use **only that one** from then on.

---

## 2. (a) Product hero reference

### P1 · MORROW, unlit (OFF)
```
model: gpt_image_2_6
aspect_ratio: "1:1"
quality: "medium"
resolution: "2k"
medias: []
```
**Prompt**
> Product reference photograph of the MORROW sunrise light: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. The glass dome is unlit, milky white.
> Three-quarter front view from slightly above (camera about 15 degrees above the base, rotated 25 degrees to the left so the brass dial and the engraving both face the camera). The object sits on a plain matte linen-coloured surface against a seamless warm linen backdrop. Soft, even daylight from a large window at camera left, gentle shadow to the right, subtle contact shadow under the base. 100 mm macro lens look, everything on the object in sharp focus. True materials: the frosted glass is slightly translucent with a fine satin texture, the walnut shows real open grain and an oiled low sheen, the brass dial has fine knurling and a soft brushed finish. Object centered, occupying about 55% of the frame width, generous empty space around it.
> Avoid: extra or fused fingers, warped or misspelled engraving, extra dials or buttons, any screen on the lamp, a visible power cable from the lamp, a second lamp, captions, subtitles, watermarks, any text other than the engraved MORROW. No props, no reflections of people, no glossy CGI look.

### P2 · MORROW, lit (GOLD), edit of P1
```
model: gpt_image_2_6
aspect_ratio: "1:1"
quality: "medium"
resolution: "2k"
medias: [{ role: "image_references", value: <P1 job_id> }]
```
**Prompt**
> Edit the reference image. Keep the object, its exact shape, proportions, materials, engraving, dial position, camera angle, framing and background exactly as they are. Change only the light: the room is now dim (exposure down about three stops, the linen backdrop falls to a soft warm grey), and the lamp is on. MORROW sunrise light: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. The dome is lit from inside with a warm gold glow, brightest at the bottom of the dome and fading upward. The glow spills a soft warm pool onto the surface around the base and catches the top edge of the walnut and the brass knurling; the engraved letters stay readable.
> Avoid: extra or fused fingers, warped or misspelled engraving, extra dials or buttons, any screen on the lamp, a visible power cable from the lamp, a second lamp, captions, subtitles, watermarks, any text other than the engraved MORROW. No bloom halo, no lens flare, no light rays.

**Use:** P1 + P2 go into **every** frame that shows the product (as `image_references`). P2 is the default; add P1 when the frame shows the OFF state.

---

## 3. (b) "Nell" character reference

Two steps: a single portrait locks the face, then a sheet locks angles, hands and wardrobe. Both text-free (no labels on the sheet).

### N1 · Nell portrait (identity anchor)
```
model: gpt_image_2_6
aspect_ratio: "3:4"
quality: "medium"
resolution: "2k"
medias: []
```
**Prompt**
> Candid head-and-shoulders photograph of Nell, a woman in her early 30s, pale skin with faint freckles across the nose and cheeks, a small mole on her left cheekbone, slightly uneven dark eyebrows, a straight nose with a small bump on the bridge, tired grey-green eyes, dark brown hair just past the shoulders with a grown-out fringe, loose and slightly tangled from sleep; no makeup; wearing a faded sage-green oversized cotton T-shirt with a slightly stretched crew neck and navy-and-white striped cotton pyjama trousers; no jewellery.
> She sits on the edge of a bed in a plain off-white room, looking just past the camera with a neutral, slightly sleepy expression, mouth closed. Soft overcast window light from the left, no makeup glow. Ordinary, specific, not model-perfect: visible pores, faint under-eye shadows, a few flyaway hairs, a crease mark from the pillow on one cheek, slightly chapped lips. 50 mm lens, eye level, natural colour, fine film grain.
> Avoid: beauty retouching, plastic skin, symmetrical model face, perfect hair, heavy makeup, glossy CGI look, extra fingers, text, watermark.

### N2 · Nell character sheet
```
model: seedream_v5_pro
aspect_ratio: "16:9"
resolution: "2k"
medias: [{ role: "image_references", value: <N1 job_id> }]
```
**Prompt**
> Character reference sheet of the same woman as in the reference image, identical face, freckles, mole, eyebrows, nose, eye colour and hair. Nell, a woman in her early 30s, pale skin with faint freckles across the nose and cheeks, a small mole on her left cheekbone, slightly uneven dark eyebrows, a straight nose with a small bump on the bridge, tired grey-green eyes, dark brown hair just past the shoulders with a grown-out fringe, loose and slightly tangled from sleep; no makeup; wearing a faded sage-green oversized cotton T-shirt with a slightly stretched crew neck and navy-and-white striped cotton pyjama trousers; no jewellery.
> Six panels on a plain warm-grey background, evenly lit with soft neutral studio light, photographic, not illustrated: (1) front head-and-shoulders, neutral expression; (2) three-quarter left head-and-shoulders; (3) right profile; (4) full body standing, barefoot, relaxed posture, showing the T-shirt and striped pyjama trousers; (5) close-up of her face on a white pillow, eyes closed, hair spread, half covered by an oatmeal linen duvet; (6) close-up of her right hand, relaxed, short unpainted nails, five fingers clearly separated.
> Same person and same clothes in every panel. Real skin texture, faint under-eye shadows, flyaway hairs. No labels, no numbers, no text, no captions, no watermark.
> Avoid: different faces between panels, beauty retouching, plastic skin, extra or fused fingers, jewellery, makeup.

**Use:** N1 + N2 in every Nell frame. Wardrobe never changes (one night, one morning).

---

## 4. (c) Bedroom location plate at night

### L1 · Bedroom, night, MORROW at EMBER (9:16, the wide geography frame)
```
model: gpt_image_2_6
aspect_ratio: "9:16"
quality: "medium"
resolution: "2k"
medias: [{ role: "image_references", value: <P2 job_id> }, { role: "image_references", value: <P1 job_id> }]
```
**Prompt**
> Wide, low photograph of an empty bedroom at night, camera at knee height in the near right corner by the door, looking diagonally across the room toward the window. The room: a small one-bed London flat bedroom, about 3 by 3.5 metres, off-white walls with faint scuffs, worn honey-coloured floorboards with a small faded rug; a double bed with a rumpled oatmeal linen duvet and two creased white pillows, headboard against the left wall; beside the head of the bed, on the window side, a simple pale oak bedside table holding the MORROW lamp, a half-full water glass, a paperback book face-down and a phone with a white charging cable trailing off the table edge; one tall sash window in the far wall with a single heavy rust-brown linen curtain on a thin black metal rail, the curtain closed with a narrow gap; outside, a cool-white LED street lamp on a post at second-floor height and a dark brick building opposite with every window unlit; a bentwood chair in the far right corner with a navy wool coat thrown over its back; a white radiator under the window.
> The lamp on the bedside table is the MORROW sunrise light from the reference images: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It is lit from inside with a dim deep amber ember glow, brightest at the bottom of the dome and fading upward, the top of the dome still almost dark. It is small in frame and is the only warm light: a faint amber pool on the tabletop and the nearest wall, the rest of the room in deep blue-black. A thin cool blue-white stripe of street light falls through the curtain gap onto the floor and the end of the bed.
> The only light sources are the MORROW lamp and the cool-white street lamp outside the window. No other lamps, no ceiling light, no moonlight, no daylight, no golden-hour light. Photographed on a 35 mm cinema camera, natural fine film grain, shallow depth of field, low-key night exposure with deep blue-black shadows, slightly imperfect real-world surfaces. Not glossy, not CGI, no bloom halos, no lens flares, no haze. Composition: bed in the lower left half, bedside table and lamp at left of center around 60% frame height, window in the upper middle, chair and coat at right edge.
> Avoid: a person, a second lamp, warped or misspelled engraving, any screen on the lamp, a visible power cable from the lamp, text, watermark, staged showroom tidiness.

### L1W · Same room, MORROW at WHITE (edit of L1)
```
model: seedream_v5_pro
aspect_ratio: "9:16"
resolution: "2k"
medias: [{ role: "image_references", value: <L1 job_id> }, { role: "image_references", value: <P2 job_id> }]
```
**Prompt**
> Edit the first reference image. Keep the room, every object, its position, the camera position, lens and framing exactly the same, and keep the curtain closed and the view outside unchanged. Change only the MORROW lamp and the light it throws: the dome is now lit from inside with a soft warm white glow, brightest at the bottom of the dome and fading upward. The whole room is now softly lit in warm white from that one source, falling off naturally with distance: the bedside table, pillows and near wall are brightest, the chair and coat in the far corner are in soft warm half-light, the shadows are still present and directional (from the lamp, not from above). The street-lamp stripe through the curtain gap is still visible but weaker. Keep the object exactly as: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable.
> Avoid: ceiling light, daylight, golden-hour sunbeams, flattened shadowless light, any added objects, text, watermark.

**Room geography (for every shot):** door + camera corner = near right. Bed headboard = left wall. Bedside table = head of the bed, window side. Window = far wall, center. Chair + coat = far right corner. Nell sleeps on the side nearest the table. She walks from the table side of the bed, 3 to 4 steps, to the window.

---

## 5. Secondary references (render only after the flagship passes review)

### U1 · UGC creator "Jo" (different person from Nell, on purpose)
```
model: nano_banana_pro
aspect_ratio: "3:4"
resolution: "2k"
medias: []
```
**[JO]** (locked)
> Jo, a woman in her late 20s, warm light-brown skin, thick dark curly hair piled in a loose messy bun with a black claw clip, strong straight eyebrows, a small gap between her front teeth, faint acne marks on her chin; no makeup; wearing an oversized faded black band-style crewneck sweatshirt with no print and grey marl jogging bottoms

**Prompt**
> Smartphone front-camera selfie of Jo, a woman in her late 20s, warm light-brown skin, thick dark curly hair piled in a loose messy bun with a black claw clip, strong straight eyebrows, a small gap between her front teeth, faint acne marks on her chin; no makeup; wearing an oversized faded black band-style crewneck sweatshirt with no print and grey marl jogging bottoms. She sits on her bed against a plain headboard, deadpan half-smile, phone held slightly above eye level and a little off-axis. Real phone photo: slight wide-angle distortion, a little noise in the shadows, natural skin with texture and shine on the nose, flyaway curls. Lit by a soft warm lamp off camera right.
> Avoid: beauty filter, influencer gloss, perfect teeth, ring-light catchlights, text, watermark, extra fingers.

Then a 4-panel sheet with `seedream_v5_pro`, 16:9, 2k, reference U1: front, three-quarter, hand holding a phone (5 fingers), full body in the hall. Same structure and negatives as N2, with [JO] pasted in place of [NELL].

### U2 · Jo's flat plate (bedroom + hall), MORROW at EMBER
```
model: gpt_image_2_6
aspect_ratio: "9:16"
quality: "medium"
resolution: "2k"
medias: [P2, P1 as image_references]
```
**[JO FLAT]** (locked)
> a small rented flat bedroom with pale grey walls and a cream roller blind pulled down; a low white laminate bedside table with a mug ring stain, a tangled white phone charger, a half-drunk mug, and the MORROW lamp; a grey-and-white checked duvet on a double bed; a pile of clean laundry on a wooden chair; a narrow dark hallway through an open door leading to a small kitchen with a white under-cabinet LED strip

**Prompt**
> Phone photo, taken at chest height from the bedroom door, of a small rented flat bedroom with pale grey walls and a cream roller blind pulled down; a low white laminate bedside table with a mug ring stain, a tangled white phone charger, a half-drunk mug, and the MORROW lamp; a grey-and-white checked duvet on a double bed; a pile of clean laundry on a wooden chair; a narrow dark hallway through an open door leading to a small kitchen with a white under-cabinet LED strip. Night, before dawn. The lamp is the MORROW sunrise light from the reference images: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It is lit from inside with a dim deep amber ember glow, brightest at the bottom of the dome and fading upward, the top of the dome still almost dark, and it is the only light in the room. Real phone night photo: noise in the shadows, slight motion softness, white balance a bit warm. Lived-in, not styled.
> Avoid: a person, a second lamp, warped or misspelled engraving, any screen on the lamp, a visible power cable from the lamp, text, watermark, showroom tidiness.

### T1 · Subtraction table set (top-down master) is specified in `other-videos.md` §3, because each removal plate is an edit of it.
