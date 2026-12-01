# MORROW: static plates (4:5) + text-overlay layout

**Status:** AWAITING RENDER (prompts and layouts final; nothing generated) · Visual & Video Production Specialist · 2026-11-30
> ⚠ **FICTIONAL BRAND, portfolio spec work.** Copy is from `03_statics/statics-copy.md` (the copy stage wins where it differs from `02_directions/directions.md`, e.g. S1 headline). Visual ideas from directions §6. Locked text blocks from `05_production/references.md`. **All typography is set in post (Figma or CapCut); plates are text-free** (decisions-log 2026-11-30). The only lettering in any plate is the engraved MORROW on the product.

## Common settings
```
model: gpt_image_2_6           # nano_banana_pro (2k, "4:5") is the named alternative for S2/S3 if skin looks too clean
aspect_ratio: "4:5"
quality: "medium"
resolution: "2k"
medias: image_references as listed per static (P1/P2 on every plate with the product)
```
Seedream 5.0 Pro has **no 4:5 ratio**; don't use it for these plates (only for "change only X" fixes, then crop to 4:5).

**Canvas for layout:** 1080×1350. Outer margin 72 px on all sides. Keep the headline and sub-lines inside x 72–1008, y 72–1180 (leave the bottom 170 px free of key text so it survives 4:5→9:16 placement crops and the feed's CTA bar proximity). Headline: serif (Fraunces-like) Regular, linen #F3ECE2 on dark plates / night blue-black #12161F on light plates. Body/sub-lines: sans (Inter-like). No outlines, no boxes, except the S6 offer strip. Every plate must pass the "squint test": the headline area is the calmest part of the image.

---

## S1 · Two clocks · "Sunrise: 08:04. Yours: 06:00."
**Refs:** L1W, L1, P2, P1, N2

**Prompt**
> Photograph taken from the open bedroom doorway at standing eye level, 28 mm lens, the dark door frame and a slice of dark hallway wall framing the left and right edges. Inside: a small one-bed London flat bedroom, about 3 by 3.5 metres, off-white walls with faint scuffs, worn honey-coloured floorboards with a small faded rug; a double bed with a rumpled oatmeal linen duvet and two creased white pillows, headboard against the left wall; beside the head of the bed, on the window side, a simple pale oak bedside table holding the MORROW lamp, a half-full water glass, a paperback book face-down and a phone with a white charging cable trailing off the table edge; one tall sash window in the far wall with a single heavy rust-brown linen curtain on a thin black metal rail, the curtain pulled fully open; outside, a cool-white LED street lamp on a post at second-floor height and a dark brick building opposite with every window unlit; a bentwood chair in the far right corner with a navy wool coat thrown over its back; a white radiator under the window. The sky in the window is pitch black night, no hint of dawn. Inside, the whole room glows warm gold from the lamp: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It is lit from inside with a warm gold glow, brightest at the bottom of the dome and fading upward. A woman is a sleeping shape under the duvet, face not visible. The contradiction is the image: cold black night in the window, a warm morning room inside.
> Composition for 4:5: window in the upper right third, lamp and bedside table at left of center around 58% height; the upper left 35% of the frame is calm, dark wall and door frame (headline area). The only light sources are the MORROW lamp and the cool-white street lamp outside the window. Photographed on a 35 mm cinema camera, natural fine film grain, slightly imperfect real-world surfaces. Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: dawn sky, daylight, ceiling light, a second lamp, warped or misspelled engraving, any screen on the lamp, a visible power cable from the lamp, text, watermark.

**Layout**
| Element | Text | Style | Position |
|---|---|---|---|
| Headline line 1 | Sunrise: 08:04. | Serif Regular, cap height 64 px, linen #F3ECE2 | Left-aligned, x 96, baseline y 230 |
| Headline line 2 | Yours: 06:00. | Same, colour dawn gold #E8A64A (the warm "inside" time) | x 96, baseline y 330 |
| Wordmark | MORROW | Sans Light, uppercase, tracking +300, cap height 26 px, linen 85% | x 96, baseline y 1170 |

---

## S2 · The reaching hand · "Snooze. We'll keep the lights on."
**Refs:** L1W, P2, P1, N2

**Prompt**
> Photograph at bed height from the foot-end side of the bed, 35 mm lens, of a woman completely hidden under a rumpled oatmeal linen duvet, just a lump and a little dark brown hair on a creased white pillow; one bare arm (pale skin with faint freckles, short unpainted nails, five fingers, no jewellery) reaches out from under the duvet toward a phone lying face-down on a simple pale oak bedside table, fingers a few centimetres from it. Beside the phone, the MORROW sunrise light: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It is lit from inside with a soft warm white glow, brightest at the bottom of the dome and fading upward, and the whole room is fully lit warm by it, the curtain behind still closed. A half-full water glass. The gag in one frame: the person is asleep, the room is up.
> Composition for 4:5: duvet lump across the lower half, arm and table in the middle band (45–75% height), lamp right of center; the top 30% is calm off-white wall softly lit (headline area). Photographed on a 35 mm cinema camera, natural fine film grain, true-to-life skin texture, slightly imperfect real-world surfaces. Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: visible face, extra or fused fingers, legible phone screen, daylight, a second lamp, warped or misspelled engraving, any screen on the lamp, a visible power cable from the lamp, text, watermark.

**Layout**
| Element | Text | Style | Position |
|---|---|---|---|
| Headline line 1 | Snooze. | Serif Regular, cap height 72 px, night blue-black #12161F | Centered, baseline y 210 |
| Headline line 2 | We'll keep the lights on. | Serif Regular, cap height 56 px, #12161F | Centered, baseline y 300 (max width 900 px) |
| Wordmark | MORROW | Sans Light, tracking +300, cap height 26 px, walnut #5A3A24 | Centered, baseline y 1170 |

---

## S3 · Permission slip · "You're not lazy. It's December."
**Refs:** N1, N2, P2

**Prompt**
> Close-up photograph at pillow height, 85 mm lens, of Nell's face half under an oatmeal linen duvet, eyes shut, asleep, the duvet pulled up over her mouth and chin so only her eyes, nose and forehead show. Nell, a woman in her early 30s, pale skin with faint freckles across the nose and cheeks, a small mole on her left cheekbone, slightly uneven dark eyebrows, a straight nose with a small bump on the bridge, tired grey-green eyes, dark brown hair just past the shoulders with a grown-out fringe, loose and slightly tangled from sleep; no makeup; wearing a faded sage-green oversized cotton T-shirt with a slightly stretched crew neck and navy-and-white striped cotton pyjama trousers; no jewellery. A dim deep amber ember light from a lamp just off frame right falls across her cheek, eyelid and the bridge of her nose; the rest of the frame falls into deep blue-black. Peaceful, not sad.
> Composition for 4:5: her face in the lower 55% of the frame, eyes at about 62% height, right of center; the upper 40% is dark pillow and shadow (headline area). Photographed on a 35 mm cinema camera, natural fine film grain, shallow depth of field, true-to-life skin texture with pores and fine lines, faint under-eye shadows, flyaway hairs. Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: beauty retouching, plastic skin, makeup, tears, sad or distressed expression, daylight, the lamp in frame, text, watermark.

**Layout**
| Element | Text | Style | Position |
|---|---|---|---|
| Headline line 1 | You're not lazy. | Serif Regular, cap height 64 px, linen #F3ECE2 | Left-aligned, x 96, baseline y 220 |
| Headline line 2 | It's December. | Serif Italic, cap height 64 px, ember #C2551F lifted to legibility (use dawn gold #E8A64A if ember fails contrast on the dark plate) | x 96, baseline y 315 |
| Wordmark | MORROW | Sans Light, tracking +300, cap height 26 px, linen 85% | x 96, baseline y 1170 |
Reviewer note (from copy): confirm the line does not read as a mental-health reference in the target market.

---

## S4 · Dictionary entry · "There's a word for 6:31."
**Refs:** P2, P1

**Prompt**
> Minimal still-life photograph on a seamless warm linen-coloured backdrop and matching linen tabletop, soft dim side light from the left like a pre-dawn room, low key but not dark. The MORROW sunrise light stands at the right third of the frame: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It is lit from inside with a warm gold glow, brightest at the bottom of the dome and fading upward, casting a soft warm pool on the linen. Front view turned slightly toward the left so dial and engraving face the camera. 90 mm lens, eye level with the base, gentle falloff. The left 58% of the frame is completely empty, evenly toned linen (space for a typeset dictionary entry). Fine grain, real fabric texture.
> Avoid: props, books, paper, any printed or handwritten text, warped or misspelled engraving, extra dials or buttons, any screen on the lamp, a visible power cable from the lamp, watermark.

**Layout** (all left column, x 96 to 600; dark text on linen)
| Element | Text | Style | Position |
|---|---|---|---|
| Headline | There's a word for 6:31. | Serif Regular, cap height 56 px, #12161F, 2 lines ("There's a word / for 6:31.") | Left-aligned x 96, baselines y 260 / 340 |
| Entry word | sleep inertia | Serif Bold Italic, cap height 40 px, #12161F | x 96, baseline y 560 |
| Part of speech | (n.) | Serif Italic, 70% opacity | Inline after the entry word |
| Definition | the groggy stretch right after waking. Usually 15–60 minutes. **[VERIFY]** | Sans Regular, cap height 22 px, line height 1.4, #12161F 85%, max width 500 px | x 96, from baseline y 630 |
| Fallback | If [VERIFY] fails: drop "Usually 15–60 minutes." | n/a | n/a |
| Wordmark | MORROW | Sans Light, tracking +300, cap height 24 px, walnut #5A3A24 | x 96, baseline y 1170 |
A thin 1 px hairline rule (#12161F at 30%) between headline and entry at y 450, 200 px wide, sells the "dictionary" read.

---

## S5 · Still life · "An object, not a gadget."
**Refs:** P2, P1

**Prompt**
> Macro still-life photograph, 100 mm macro lens, low three-quarter angle close to the front-right of the MORROW sunrise light: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It is lit from inside with a warm gold glow, brightest at the bottom of the dome and fading upward. In crisp focus: the knurled brass dial (fine knurling, soft brushed finish) and the engraved MORROW letters on the oiled walnut, open grain and soft sheen visible; the frosted glass above glows and falls softly out of focus, light bleeding through its satin texture onto the top edge of the walnut. Sitting on a dark night blue-black surface, background deep blue-black, the only light is the lamp itself. Crafted, heirloom feeling.
> Composition for 4:5: the base and dial run across the lower-middle (55–80% height), the glowing glass fills the middle; the top-left 30% is soft dark background (headline area). Natural fine grain. Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: warped or misspelled engraving, extra dials or buttons, any screen on the lamp, a visible power cable from the lamp, text, watermark.

**Layout**
| Element | Text | Style | Position |
|---|---|---|---|
| Headline line 1 | An object, | Serif Regular, cap height 64 px, linen #F3ECE2 | Left-aligned x 96, baseline y 220 |
| Headline line 2 | not a gadget. | Serif Italic, cap height 64 px, dawn gold #E8A64A | x 96, baseline y 315 |
| Wordmark | (none; the engraving on the product is the brand mark in this one) | n/a | n/a |

---

## S6 · Count the buttons · "Count the buttons."
**Refs:** T5 plate from other-videos.md §3 (if rendered), P1, P2, N2

**Prompt**
> Top-down photograph, camera 85 degrees above a pale oak bedside-table top that fills the frame, the table bare except for the MORROW sunrise light at the center of the frame, its front facing the bottom of the frame: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It is lit from inside with a soft warm white glow, brightest at the bottom of the dome and fading upward, and casts a warm circle of light on the wood. A woman's hand enters from the bottom right; her thumb rests on the knurled brass dial (pale skin with faint freckles, short unpainted nails, five fingers clearly separated, no jewellery). Real wood grain, a faint water ring, a little dust. 35 mm lens, crisp focus, fine grain.
> Composition for 4:5: lamp center at about 55% height; bare wood across the top 30% (headline and sub-line area) and the bottom 18% (offer-strip area). Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: any other objects, extra or fused fingers, extra dials or buttons, any screen on the lamp, a visible power cable from the lamp, warped or misspelled engraving, text, watermark.

**Layout**
| Element | Text | Style | Position |
|---|---|---|---|
| Headline | Count the buttons. | Serif Regular, cap height 64 px, #12161F | Centered, baseline y 200 |
| Sub-line | None. One brass dial. No screen. | Sans Regular, cap height 26 px, #12161F 85% | Centered, baseline y 270 |
| Wordmark (main) | MORROW | Sans Light, tracking +300, cap height 24 px, walnut #5A3A24 | Centered, baseline y 1200 |
| **[OFFER] variant strip** | `[OFFER]` | Strip: night blue-black #12161F at 92%, full width minus 72 px margins, 96 px tall, centered at y 1150; text sans Semibold, cap height 28 px, linen #F3ECE2, centered. Wordmark moves up to baseline y 1060 | Placeholder only: no offer exists in product-facts.md |

---

## Inspection gate (lead producer, per plate)
1. Engraving spelled MORROW, small, centered; dial right of center; dome:base proportion matches P1.
2. No generated text anywhere else (receipts, phone screens, books).
3. Hands: five fingers; skin real; Nell's freckles/mole match N2 (S3).
4. The headline area is the calmest region of the plate (squint test).
5. Light: S1–S3 only lamp + street lamp; no daylight.
Then set type to the layout tables, export 1080×1350 PNG (sRGB), and mark `FINISHED MEDIA` only after the composed file is inspected.
