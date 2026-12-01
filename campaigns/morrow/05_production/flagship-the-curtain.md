# FLAGSHIP · "The Curtain" · 30 s · 9:16 · production package

**v2: review round 1 fixes applied** (`06_review/review-round-1-flagship.md`, all 11 fixes accepted by the lead producer, decisions-log 2026-12-01)

**Status:** AWAITING RENDER (prompts, storyboard and edit plan final; nothing generated, nothing heard, nothing watched) · Visual & Video Production Specialist · 2026-12-01
> ⚠ **FICTIONAL BRAND, portfolio spec work.** Script: `04_scripts/scripts.md` §1 (approved). References: `05_production/references.md`. All locked text blocks ([PRODUCT], [NELL], [ROOM], light states, [LIGHT RULE], [CINE STYLE]) are pasted in full in the Render queue (§7); do not paraphrase them.

### Changelog v1 → v2
| # | Fix (review §1) | Where applied |
|---|---|---|
| 1 | "London sunrise: 08:04" moved from 3.0–5.6 to the reveal, **19.6–22.2**. "06:00" now hard in at **0.0**, held to **4.2** across the 2.5 cut | §2 shots 2/6, §6 text table |
| 2 | Shot 5: no hand entry. The hand is **already on the dial** in SF5′; EF5′ is an **edit** of SF5′ (a few degrees of rotation, light GOLD→WHITE). Stills fallback | F7, F8, F17 |
| 3 | Shot 6: new **end frame EF6**; she starts **one step** from the window; **6a/6b** cut-on-action fallback | F9, F10, F18, F21, F22 |
| 4 | Shot 7: she **draws** the curtain closed (no "falls shut"); head-turn fallback | F11, F19, F23 |
| 5 | **No in-clip light changes** in V2, V3, V4; the progression is done as CapCut grade keyframes. V1 and V5 change light only through near-identical start/end pairs | F14–F16, §6 grade keyframes |
| 6 | Shot 3: no travelling light edge. Constant GOLD render; the camera reveals objects already lit | F4, F5, F15 |
| 7 | Hook frame 1: fingertip-sized ember, cool reflection on the right edge, 2% push, "06:00" from frame 0. New end frame SF1b | F1, F2, F13 |
| 8 | Phone **face-down, screen dark**; paperback with a **plain dark cover**; building opposite with **no signs** | F3–F5, F7, F10, F12, F14, F15 |
| 9 | Sodium leftovers: none in this file (all cool-white LED). Decisions are logged in decisions-log 2026-12-01. Script/directions wording is for the scriptwriter and CD | n/a here |
| 10 | Music as **two segments** (A 6.0–19.0, B = the track's final chord at 26.0). Exterior **through closed glass**. Project and export at **24 fps** | §5, §6 |
| 11 | `genre: "drama"` **verified** with `models_explore` on 2026-12-01 (options: auto, action, horror, comedy, noir, drama, epic), so it stays. P2 added to V7. SF4 cool-fill sentence fixed | §1, F6, F19 |

**Also changed in v2 (not from the review):**
- **Room references:** L1 FAILED (the curtain rendered open). Use **L1b** (an edit of L1: curtain closed with a narrow gap, EMBER) and **L1Wb** (the same room in full warm WHITE light). The lead producer fills in their job IDs. L1 and L1W are not used anywhere.
- **Hands kept small:** N2's hand panel is ambiguous (the thumb is hidden), so every hand is small in frame and partly occluded by the dial, the base or the curtain folds. N2 is used for skin tone and freckles only.
- **[PRODUCT] in every frame where the lamp is visible**, including SF7/V7 and V6, which v1 left out.
- Full prompts now live in a single place (§7 Render queue) so that two copies cannot drift apart. §3 holds the shot design and points to the F-IDs.

**Rules for this film:** no VO; two light sources only (MORROW + the cool-white LED street lamp); the camera is locked, or moves only because the light or Nell moves; all supers are added in CapCut; no alarm sound; the film ends on the last meaningful frame; **no light ramps inside a generated clip** (only start/end pairs or grade keyframes).

---

## 1. Render plan (trial: 1 image + 1 video at a time; expires 2 Dec 16:28 Berlin)

| Step | Job | Model | Count |
|---|---|---|---|
| 0 | Locked refs: P1, P2, N1, N2 (done). L1b, L1Wb (rendering, IDs from the lead) | n/a | n/a |
| 1 | Start/end frames F1–F12 | `gpt_image_2_6` (medium, 2k, 9:16) / `seedream_v5_pro` (2k, 9:16) for the edit-type end frames F2, F8 | 12 images |
| 2 | **Gate each frame** against P1/P2/N1/N2/L1b/L1Wb (product geometry, engraving, face, room layout, digits on hands, no screens or text) | lead producer | gate |
| 3 | Videos F13–F20 (a shot's video can start as soon as its frames pass, in the video lane, while the image lane continues) | `seedance_2_0`, 720p | 8 videos, 38 s generated for 30 s used |
| 4 | Frame sheets and a cut check on every clip; re-roll failures (max 2 re-rolls per shot); conditional jobs F21–F24 only if their trigger fires | sandbox / lead | gate |
| 5 | Edit in CapCut (§6) at 24 fps, export, loudness check | editor | n/a |

**Common video settings (F13–F24)**
```
model: seedance_2_0
aspect_ratio: "9:16"
resolution: "720p"
mode: "std"            # if the trial refuses std, use "fast" (480p/720p only)
bitrate_mode: "high"
generate_audio: false  # all sound is designed in the edit
genre: "drama"         # verified with models_explore 2026-12-01
```
Seedance 2.0 allows a maximum of 9 images across `start_image` + `end_image` + `image_references`. Every job below uses ≤5.

**Common image settings**
```
gpt_image_2_6:   aspect_ratio "9:16", quality "medium", resolution "2k", refs as image_references
seedream_v5_pro: aspect_ratio "9:16", resolution "2k", refs as image_references (the first ref is the image being edited)
```

---

## 2. Shot list / storyboard

| # | Time (edit) · 24 fps frames | Shot size & lens | Camera move (motivation) | Action | Light | Continuity notes | Refs used |
|---|---|---|---|---|---|---|---|
| 1 | 0.0–2.5 · f0–60 | Extreme macro, 100 mm macro | Very slow push-in, ~2% (frame 1 has motion even if the glow change is subtle) | A fingertip-sized ember low in the glass grows to fill the lower third of the dome | EMBER (SF1) → fuller EMBER (SF1b); thin cool reflection on the right edge throughout | "06:00" on screen from frame 0. Base and engraving never in frame | P2, P1 → SF1 (F1), SF1b (F2) |
| 2 | 2.5–6.0 · f60–144 | Wide, low (knee height), 24 mm, from the door corner | Locked (stillness = it is still night) | Nell is a shape under the duvet; tiny breathing movement | Constant EMBER; cool LED stripe through the curtain gap | Matches L1b exactly. Phone face-down, screen dark. "06:00" holds to 4.2, then no text | L1b, P2, P1, N2 → SF2 (F3) |
| 3 | 6.0–11.0 · f144–264 | Medium close, 50 mm, along the far wall at table height | Slow lateral dolly right, constant speed (the eye travels where the light already is) | Reveals, in order: plain-cover book, face-down phone, water glass (warm rim), wall, radiator + curtain stripe, chair + navy coat | **Constant GOLD render**; warming done as a grade keyframe 6.0→11.0 | No travelling light edge, no beam. Lamp leaves frame left in the first second | L1b, L1Wb, P2, P1 → SF3 (F4), EF3 (F5) |
| 4 | 11.0–14.5 · f264–348 | Close-up, pillow height, 85 mm, 3/4 on her face | Locked (intimacy) | Eyes open at 12.5 (f300), unstartled; one blink; she looks toward the lamp (frame right) | Constant GOLD from frame right; far side of her face in deep shadow, **no other light** | Hair on the pillow as in N2 panel 5. Her hand is nowhere near the lamp | N1, N2, P2, L1b → SF4 (F6) |
| 5 | 14.5–17.5 · f348–420 | Insert, 45° front-right, table height, 85 mm | Locked (the product is the hinge) | **Hand already on the dial**; it turns a few degrees at 14.9 (f358); dome rises GOLD → WHITE from 15.0 (f360); engraving catches the light | GOLD → WHITE (SF5′ → EF5′) | Hand small, lower left, never covering the engraving. Book (plain cover), glass, phone face-down as in shot 3 | P2, P1, N2, L1b → SF5′ (F7), EF5′ (F8) |
| 6 | 17.5–22.5 · f420–540 | Medium, from behind at shoulder height, 35 mm | Gentle follow (we go where she goes) | **One** barefoot step (17.5–18.4), grips the curtain edge (18.4–18.7), pull completes at **19.0** (f456); she holds the edge and looks out. "London sunrise: 08:04" 19.6–22.2 | Room WHITE; after the pull, cool LED light rims her hair, shoulders and the window frame | Curtain opens to the right. Street lamp at the upper left of the view. No signs, no lit windows opposite. Lamp soft at the left edge, chair + coat at the right | L1Wb, L1b, N1, N2, P2 → SF6 (F9), EF6 (F10) |
| 7 | 22.5–26.0 · f540–624 | Medium close, 50 mm, reverse from the window wall | Locked (hold on the decision) | Split face; tiny dry smile at 24.0 (f576); at 25.0 (f600) **she draws the curtain closed** with the hand holding it; the cool light slides off her face | LED + WHITE → WHITE only | Sash closed throughout. Fallback: head turn into the warm room, swish off-screen | N1, N2, L1Wb, P2 → SF7 (F11) |
| 8 | 26.0–30.0 · f624–720 | Hero, table height, 65 mm | Very slow push-in (~3%) (the room settles) | Nothing moves but the light | Steady WHITE; room soft behind (coat, chair, unmade bed, closed curtain) | Lamp lower-middle, top 45% calm for the end line. Engraving legible. **Video and still both made**; pick on engraving stability | P2, P1, L1Wb → SF8 (F12) |

**Total:** 7 cuts + two motivated moves (shot 3 dolly, shot 6 follow) + two micro-pushes (1, 8). Text holds: "06:00" 4.2 s · "06:30" 1.6 s · "London sunrise: 08:04" 2.6 s · end line 3.6 s.

**On-screen sequence (the punchline order):** 06:00 → 06:30 on her waking face → curtain: night → "London sunrise: 08:04" → "Morning shows up before you do."

---

## 3. Shot design and prompt pointers (full prompts in §7)

### Shot 1 · 0.0–2.5 · "Ember wakes" · F1, F2 → F13
- Frame 1 carries four signals: the ember (warm), the cool edge reflection (night), the 2% push (motion) and "06:00" (a question).
- **Gate F1:** the ember is clearly visible (not a dot on black), the cool reflection is on the right edge, no engraving. **Gate F2:** nothing changed except the glow.
- **Fallback (no render):** F1 → F2 as stills, a 2.5 s crossfade in CapCut with a continuous 100 → 102% scale keyframe across both.

### Shot 2 · 2.5–6.0 · "It is still night" · F3 → F14
- Constant EMBER, no brightening in the render. Optional grade keyframe only (§6).
- Use clip 0.2–3.7. The bus SFX at 4.5 and the breathing carry the shot after "06:00" leaves at 4.2.

### Shot 3 · 6.0–11.0 · "The room is ready" · F4, F5 → F15
- Rendered at constant GOLD. The warming is a grade keyframe on this clip only (§6). The dome is out of frame after the first second, so nothing contradicts the grade.
- EF3 uses SF3 + L1b + L1Wb so that the radiator, curtain and chair match the plate.
- **Fallback F24** if start/end interpolation morphs objects: the same prompt with SF3 only.

### Shot 4 · 11.0–14.5 · "Woken by light, not noise" · F6 → F16
- Constant GOLD on her face; no "strengthens". The cool fill is removed (by the room geography, street light cannot reach her from behind).
- Generate 5 s and slip the in-point so the eyes open at 12.5 (target clip 1.5, use 0.0–3.5).

### Shot 5 · 14.5–17.5 · "The only interaction" · F7, F8 → F17
- The hand is already gripping the dial in the start frame. The end frame is a Seedream **edit** of the start frame: the dial and wrist rotated a few degrees, the light at WHITE. Only those two things change.
- **Gate F7:** count digits (one thumb and one index finger on the dial, the other fingers curled and partly hidden; no sixth digit, nothing fused); the engraving is uncovered and spelled correctly.
- Use clip ~0.1–3.1, slipped so the turn lands at 14.9.
- **Fallback (no render):** SF5′ held 14.5–14.9, a 0.4 s crossfade to EF5′ (14.9–15.3), with a continuous 100 → 101.5% scale across both. The click SFX sells the turn. A still hand is acceptable; a morphing hand is not.

### Shot 6 · 17.5–22.5 · "The curtain" · F9, F10 → F18
- She starts **one step** from the window with her right hand rising. EF6 provides the exterior, which no room reference shows. If the lead judges that the failed L1's *exterior* (not its curtain) is correct (cool LED lamp at the upper left, dark brick, no lit windows, no signs), it may be added to F10 as an extra reference for the view only.
- V6 must end with her hand still on the curtain edge (it matches SF7).
- **Fallback (cut on action), conditional jobs:** **6a** = F21 (SF6 only, step + grip, cut before the pull, used 17.5–18.9); **6b** = F22 (EF6 held, still), used 18.9–22.5. Or use EF6 as a still with a 1% push instead of F22. The pull happens across the cut; the rail swish at 19.0 sells it.
- Super: "London sunrise: 08:04" at 19.6–22.2, y 1250. If it sits on her head or shoulders in the EF6 framing, move it to y 1150 (or to the dark lower band, but never below y 1536).

### Shot 7 · 22.5–26.0 · "She chooses the inside morning" · F11 → F19
- She draws the curtain with the hand already holding it. A curtain never moves by itself.
- **Fallback F23:** the head-turn version. The swish then plays off-screen at 25.0, and shot 8's background shows the curtain closed.

### Shot 8 · 26.0–30.0 · "Hero" · F12 → F20
- Both versions are made by default: **V8** (F20, use 0.5–4.5) and **SF8 as a still** (F12, 2k, CapCut scale 100 → 103% over 4.0 s, linear). Check the engraving frame by frame in V8. If any letter shimmers or warps, use the still (it is sharper than upscaled 720p anyway).

---

## 4. Camera, light and continuity notes
- **Light progression is the continuity spine:** EMBER (1, 2) → GOLD graded up from darker (3) → GOLD (4) → GOLD→WHITE at 15.0 (5) → WHITE (6–8). Before 15.0, no shot may be brighter than the next one. The reviewer checks the dome level shot to shot on a frame sheet. Brightness changes come only from (a) start/end pairs (shots 1 and 5) or (b) grade keyframes (shots 2–4).
- **Street lamp:** cool white, steady, always at the upper left of the view from the room. Inside the room it appears only as the curtain-gap stripe (1–5) and on Nell (6–7).
- **No screens, no generated text:** phone face-down with a dark screen in every frame that shows the table; paperback with a plain dark cover; building opposite with no signs. The only generated letters are the engraved MORROW (legible in 5 and 8; soft or out of frame elsewhere).
- **Screen direction:** the lamp is always on the bed's table side. Nell looks toward frame right in shot 4; her hand comes from frame left in shot 5; the curtain opens to the right in shot 6. Shot 7 crosses the axis on purpose (reverse from the window wall).
- **Hands:** small in frame, partly occluded (by the base in 5, by the curtain folds in 6–7). No jewellery.
- **Nell:** hair, T-shirt and freckles checked against N1/N2 in shots 4, 6 and 7.
- **Product:** P2 (+P1 where the base or engraving is seen) is attached to every frame showing the lamp; the [PRODUCT] string is identical in every prompt.
- **Cut logic:** 1→2 macro to geography; 2→3 the light starts to matter (music in); 3→4 the light reaches her; 4→5 she reaches back (hand already there: the ellipsis hides the reach); 5→6 ellipsis to the window (never show her getting out of bed); 6→7 reverse on the reveal; 7→8 cut on the curtain closing.

---

## 5. Sound

**Music:** licensed felt piano, sparse single notes, intimate, no percussion. **60 BPM**, 4/4 (1 beat = 1.0 s; the cuts at 6.0, 11.0 and 26.0 land on beats, 14.5, 17.5 and 22.5 on half-beats). Library search terms: "felt piano minimal sparse intimate 60 bpm", "solo soft piano lullaby night". Sources: Artlist, Epidemic Sound, Meta Sound Collection (commercial licence; record the track ID and licence in INDEX.md). No music is generated.

**Two-segment music edit (fix 10):**
- **Segment A, 6.0–19.0 (13 s):** choose the in-point so the track's first clear note lands on 6.0. Choose a track (and slide the in-point) so that a phrase peak or a sustained chord sits at 15.0, and a rest or a decaying note covers 12.0–13.0 (accept one soft note there if no track allows it). At 19.0, cut to −30 dB over 4 frames (19.0–19.17).
- **Segment B, 26.0–30.0:** the **same track's own final resolving chord**, its attack placed on the 26.0 cut, ringing to 30.0. Pick a track whose last chord rings at least 4 s. No fade to silence before 30.0.

**Cue sheet (seconds)**

| Time | Cue | Note |
|---|---|---|
| 0.0 | Room tone bed in (about −40 LUFS short-term, a quiet flat at night) | No music; the quiet is the hook |
| 0.2 | SFX radiator tick #1 | Dry, close |
| 1.6 | SFX radiator tick #2 | |
| 1.8 | SFX faint distant car swish | Very low, panned 30% left |
| 4.5 | SFX far-off bus passing | Low, slow pass L→R |
| **6.0** | **Music segment A in**: first note on the cut | |
| 9.5 | SFX soft cloth rustle | Under the piano |
| 11.0 | Piano note on the cut (if the track allows) | |
| 12.0–13.0 | No new notes (decay) | Eyes open at 12.5 in near-silence. No alarm |
| 14.8–15.0 | Music ducked −6 dB | So the click reads |
| 14.9 | SFX knurled dial click, small and dry | Up front, −14 dBFS peak |
| **15.0** | **Phrase peak / sustained chord** (aligned via the in-point) | On GOLD → WHITE |
| 17.6–18.4 | SFX bare feet on floorboards, **1–2 steps**, one soft creak | Was 3–4 steps in v1 |
| **19.0** | Music segment A to −30 dB (4 frames) + SFX curtain-rail swish (metal rings on a rail + heavy linen) | The reveal |
| 19.0–25.0 | SFX exterior **through closed glass**: a muffled low city hum, one distant car, about 6 dB below a window-open bed, **no air tone** | The sash stays closed |
| 25.0 | SFX softer curtain swish (on-screen with the draw, or off-screen with the F23 fallback); the exterior bed cuts with it | Back inside |
| 25.0–26.0 | Room tone only | One breath of quiet |
| **26.0** | **Music segment B**: the final chord on the cut to the hero | Rings to 30.0 |
| 30.0 | End | Last frame = chord tail + end line |

**Ducking / levels:** no VO. Music sits at about −20 LUFS short-term under the SFX; the −6 dB duck at 14.8–15.0 is listed above. Final mix −14 LUFS integrated, true peak ≤ −1 dBTP (check with `ffmpeg -af ebur128` after export).

**SFX sources:** a licensed library (Epidemic / Artlist SFX / Meta Sound Collection). Native AI audio is off on every shot.

---

## 6. CapCut edit instructions

**Project:** 9:16, 1080×1920, **24 fps** (matches the Seedance source; decisions-log 2026-12-01). Import the clips (720p; CapCut scales them to fill). Paid upscale is not in the trial; if the user does not authorise it, add Adjust → Sharpen +10 on the adjustment layer only. Check each clip's frame rate with `ffprobe`; if one is not 24 fps, flag it before editing.

**Track layout**
| Track | Content |
|---|---|
| V1 | Shots 1–8, hard cuts (or 6a/6b, 5 stills, 1 stills, 8 still per the gates) |
| Adjustment layer (0–30 s) | Global grade + film grain |
| T1 | Supers (timecodes) |
| T2 | End line + wordmark |
| A1 | Music (segment A 6.0–19.0, segment B 26.0–30.0) |
| A2 | SFX (one-shots) |
| A3 | Ambience beds (room tone 0–19 and 25–30, exterior through glass 19–25) |

**Cut points (s / frame at 24 fps):** 2.5/60 · 6.0/144 · 11.0/264 · 14.5/348 · 17.5/420 · 22.5/540 · 26.0/624 · end 30.0/720. Action anchors: eyes open 12.5/f300, dial turn 14.9/f358, swell 15.0/f360, pull complete 19.0/f456, smile 24.0/f576, curtain draw 25.0/f600. Slip in-points to land them; never retime.

**Transitions:** none on the cut points. All hard cuts. The story is carried by the light changing level between shots; dissolves would blur those steps and read as "AI montage". The only dissolves are *inside* a shot as stills fallbacks (shot 1 F1→F2, shot 5 SF5′→EF5′), and those are within one locked framing, so they read as the light changing, not as a transition.

**Speed ramps:** none. If V3's dolly feels fast, slow the whole clip uniformly to 90% (frame blending off) and re-trim to 5.0 s.

**Grade keyframes (clip-level, under the global layer) — this replaces the in-clip light ramps**
| Shot | Time | Keyframes (linear) | Why |
|---|---|---|---|
| 2 | 2.5 → 6.0 | Exposure −0.10 → 0 (optional, almost invisible) | Keeps the "time is passing" feeling without asking the model for it |
| 3 | 6.0 → 11.0 | Exposure −0.5 → 0, Temperature 0 → +6 | The room warms as we travel; the dome is out of frame |
| 4 | 11.0 → 12.4 | Exposure 0 → +0.15, Temperature held at +6 (matches the end of shot 3) | A touch more light on her face before her eyes open; no change after 12.4 |
| 5 | none | the GOLD→WHITE rise comes from SF5′→EF5′ | |

**Color (adjustment layer, 0–30 s):** Temperature −5 (keeps the night blue; the lamp stays warm because it is a highlight), Contrast +6, Highlights −12 (protects the dome from clipping), Shadows +4, Saturation −6, Vignette 8, Film grain low (~15). Before the global layer, match the white balance of the dome across shots 5–8 so WHITE looks the same. Target palette: shadows #12161F, glow between ember #C2551F and dawn gold #E8A64A, never clipped white on the dome.

**Text style**
- Fonts: headline serif = Fraunces if imported, else the closest refined serif (not decorative or condensed). Sans = Inter if available, else the cleanest neutral grotesk.
- Colour: linen #F3ECE2 at 92%. No outline, no box. Shadow: black 25%, blur 6, distance 0.
- Safe zone (1080×1920): text only between y 269 px (14%) and y 1536 px (80%), and x 90–990 px.

| Super | In → out (s / frame) | Font / size | Position (center) | Animation |
|---|---|---|---|---|
| "06:00" | **0.0 → 4.2** (f0 → f101) | Sans Regular, tabular figures, tracking +8%, cap height ≈ 40 px | x 540, y 1250 | **Hard in at frame 0** (no fade), held across the 2.5 cut, fade out 0.3 s (3.9 → 4.2) |
| "06:30" | 11.6 → 13.2 (f278 → f317) | Same as "06:00" | x 540, y 1250 | Fade 0.3 / 0.3 |
| "London sunrise: 08:04" | **19.6 → 22.2** (f470 → f533) | Sans Regular, cap height ≈ 36 px, tracking +4% | x 540, y 1250 (move to y 1150 if it sits on her in the EF6 framing) | Fade 0.3 / 0.3 |
| "Morning shows up before you do." | 26.4 → 30.0 (f634 → f720) | Serif Regular, cap height ≈ 52 px, 2 lines "Morning shows up / before you do.", line spacing 1.15, centered | x 540, y 660 | Fade in 0.5 s, hold to the last frame |
| "MORROW" wordmark | 27.2 → 30.0 (f653 → f720) | Sans Light, uppercase, tracking +300, cap height ≈ 28 px, #E8A64A at 90% | x 540, y 800 | Fade in 0.4 s, hold |

All supers ≤7 words and held ≥1.2 s (4.2 / 1.6 / 2.6 / 3.6 s). "London sunrise: 08:04" is sourced (product-facts F10, solstice figure); swap it if the flight runs outside late December. No speech, so no captions/SRT.

**Export:** 1080×1920, **24 fps**, H.264, bitrate "Higher" (or custom 16–20 Mbps), AAC 48 kHz 320 kbps.

**Post-export checks (lead producer, sandbox):** frame sheet (product, face and light-level consistency), scene cuts at 2.5/6/11/14.5/17.5/22.5/26, loudness −14 LUFS ±1, last 0.5 s not empty, no generated text other than the engraving. Then run `studio/quality-checklist.md` with every item marked `inspected`.

---

## 7. Render queue (Round 2)

**Status of every job: AWAITING RENDER.** Executed by the lead producer in Claude chat on the user's trial, one image + one video at a time. Run the images in order (F1–F12); each video can start as soon as its frames pass the gate. Replace `<L1b>` and `<L1Wb>` with the job IDs. A reference written `F<n>` means the job ID of that completed job.

**Locked asset IDs:** P1 `d5cdb9ba-ffbf-4b21-a28a-c252be485bdd` · P2 `a35f9dcb-aee8-47d9-b4a2-324895461d5f` · N1 `ab335c32-e747-401c-a94f-6e28ae60c622` · N2 `a250a0c0-9a17-46b7-a6bf-56cbd9669190` · L1b `<lead fills in>` · L1Wb `<lead fills in>`

**Count:** 20 core jobs (12 images F1–F12, 8 videos F13–F20, 38 s of video in total) + 4 conditional videos (F21–F24, run only if their trigger fires; max 20 s more).

### Images

**F1 · SF1 (shot 1 start frame)**
`gpt_image_2_6` · aspect_ratio "9:16" · quality "medium" · resolution "2k" · image_references: P2, P1
> Extreme macro photograph in an almost completely dark bedroom at night. The frame is filled by the lower curve of the frosted glass dome of the MORROW sunrise light: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It is lit from inside with a dim deep amber ember glow, brightest at the bottom of the dome and fading upward, the top of the dome still almost dark; this is the very first moment of the glow: a small ember glow about the size of a fingertip, clearly visible, low inside the glass, softly lighting the satin texture around it; a thin, cool blue-white reflection from a street light runs down the right edge of the glass. Only a sliver of the walnut base edge at the bottom of the frame, out of focus, no engraving visible. Surroundings pure deep blue-black. 100 mm macro lens, very shallow depth of field, fine film grain, true frosted-glass micro-texture. Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: extra dials or buttons, any screen on the lamp, a visible power cable from the lamp, light rays, sparkles, captions, watermarks, any text.

**F2 · SF1b (shot 1 end frame, edit of F1)**
`seedream_v5_pro` · aspect_ratio "9:16" · resolution "2k" · image_references: F1, P2
> Edit the first reference image. Keep the camera, framing, focus, glass texture and the thin cool reflection on the right edge exactly the same. Change only the glow: the deep amber light now fills the lower third of the dome, brightest at the bottom and fading upward, the top of the dome still almost dark. The walnut base and engraving stay out of frame.
> Avoid: any text, light rays, sparkles, a change in the glass shape, a change in framing.

**F3 · SF2 (shot 2 start frame)**
`gpt_image_2_6` · aspect_ratio "9:16" · quality "medium" · resolution "2k" · image_references: L1b, P2, P1, N2
> Recreate the bedroom from the first reference image exactly: same camera position (knee height in the near right corner by the door, wide 24 mm lens), same framing, same objects. The room: a small one-bed London flat bedroom, about 3 by 3.5 metres, off-white walls with faint scuffs, worn honey-coloured floorboards with a small faded rug; a double bed with a rumpled oatmeal linen duvet and two creased white pillows, headboard against the left wall; beside the head of the bed, on the window side, a simple pale oak bedside table holding the MORROW lamp, a half-full water glass, a paperback book face-down and a phone with a white charging cable trailing off the table edge; one tall sash window in the far wall with a single heavy rust-brown linen curtain on a thin black metal rail, the curtain closed with a narrow gap; outside, a cool-white LED street lamp on a post at second-floor height and a dark brick building opposite with every window unlit; a bentwood chair in the far right corner with a navy wool coat thrown over its back; a white radiator under the window. The phone on the bedside table lies face-down, screen dark. The paperback has a plain dark cover with no lettering. No signs or lettering anywhere.
> Now Nell is asleep in the bed on the side nearest the bedside table, only a shape under the duvet with a little dark brown hair on the pillow, face turned away and not visible (Nell, a woman in her early 30s, pale skin with faint freckles across the nose and cheeks, a small mole on her left cheekbone, slightly uneven dark eyebrows, a straight nose with a small bump on the bridge, tired grey-green eyes, dark brown hair just past the shoulders with a grown-out fringe, loose and slightly tangled from sleep; no makeup; wearing a faded sage-green oversized cotton T-shirt with a slightly stretched crew neck and navy-and-white striped cotton pyjama trousers; no jewellery).
> The lamp is the MORROW sunrise light: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It is lit from inside with a dim deep amber ember glow, brightest at the bottom of the dome and fading upward, the top of the dome still almost dark. Small in frame, the only warm light. A thin cool blue-white stripe of street light through the curtain gap.
> The only light sources are the MORROW lamp and the cool-white street lamp outside the window. No other lamps, no ceiling light, no moonlight, no daylight, no golden-hour light. Photographed on a 35 mm cinema camera, natural fine film grain, low-key night exposure with deep blue-black shadows, slightly imperfect real-world surfaces. Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: visible face, a second lamp, a lit phone screen, warped or misspelled engraving, any screen on the lamp, a visible power cable from the lamp, signs, book-cover lettering, text, watermark.

**F4 · SF3 (shot 3 start frame, GOLD)**
`gpt_image_2_6` · aspect_ratio "9:16" · quality "medium" · resolution "2k" · image_references: L1b, L1Wb, P2, P1
> Medium close shot at bedside-table height, 50 mm lens, side-on to the far wall of the bedroom from the first reference image. Frame left: the edge of the oatmeal linen duvet. Center-left: the simple pale oak bedside table with the MORROW sunrise light at the left edge of frame: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It is lit from inside with a warm gold glow, brightest at the bottom of the dome and fading upward. On the table, already in the lamp's warm light: the phone lies face-down, screen dark, its white charging cable trailing off the table edge; the paperback has a plain dark cover with no lettering, lying face-down; a half-full water glass with a warm highlight on its rim. The off-white wall behind is softly lit warm near the lamp and falls off gradually into deep blue-black toward the right of frame.
> The only light sources are the MORROW lamp and the cool-white street lamp outside the window. No other lamps, no ceiling light, no moonlight, no daylight, no golden-hour light. Photographed on a 35 mm cinema camera, natural fine film grain, shallow depth of field, low-key night exposure, slightly imperfect real-world surfaces (a water ring on the oak, a creased book spine). Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: a person, a second lamp, a lit phone screen, a light beam or spotlight edge, warped or misspelled engraving, any screen on the lamp, a visible power cable from the lamp, book-cover lettering, text, watermark.

**F5 · EF3 (shot 3 end frame)**
`gpt_image_2_6` · aspect_ratio "9:16" · quality "medium" · resolution "2k" · image_references: F4, L1b, L1Wb, P2
> Same camera height, lens and light as the first reference image, but the camera has travelled about 1.5 metres to the right along the far wall; the bedside table, the phone and the book are now out of frame to the left. In frame: the bare off-white wall, the white radiator under the window, the heavy rust-brown linen curtain closed with a narrow gap and a thin cool blue-white stripe of street light at the gap, and in the far right corner the bentwood chair with a navy wool coat thrown over its back in soft warm half-light. Everything is lit by the warm gold light of the MORROW lamp off screen left, dimmer the further it is from the lamp; constant, even falloff, no beam or edge. Room layout matches the second and third reference images.
> The only light sources are the MORROW lamp (off screen left) and the cool-white street lamp outside the window. No other lamps, no ceiling light, no moonlight, no daylight, no golden-hour light. Photographed on a 35 mm cinema camera, natural fine film grain, shallow depth of field, low-key night exposure. Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: a person, a second lamp, a spotlight edge, daylight, signs, text, watermark.

**F6 · SF4 (shot 4 start frame)**
`gpt_image_2_6` · aspect_ratio "9:16" · quality "medium" · resolution "2k" · image_references: N1, N2, P2, L1b
> Close-up at pillow height, 85 mm lens, three-quarter view of Nell asleep on her side on a creased white pillow, facing toward the bedside lamp just off screen right. Nell, a woman in her early 30s, pale skin with faint freckles across the nose and cheeks, a small mole on her left cheekbone, slightly uneven dark eyebrows, a straight nose with a small bump on the bridge, tired grey-green eyes, dark brown hair just past the shoulders with a grown-out fringe, loose and slightly tangled from sleep; no makeup; wearing a faded sage-green oversized cotton T-shirt with a slightly stretched crew neck and navy-and-white striped cotton pyjama trousers; no jewellery. Eyes closed, mouth relaxed, the oatmeal linen duvet pulled up to her jaw, the stretched T-shirt collar just visible, her hands out of frame under the duvet. Warm gold light from the lamp off screen right falls across her cheek, nose and eyelid; the far side of her face falls into deep blue-black shadow; no other light on her.
> Photographed on a 35 mm cinema camera, natural fine film grain, shallow depth of field, true-to-life skin texture with pores and fine lines, freckles, faint under-eye shadows, a crease from the pillow, flyaway hairs. Low-key. Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: beauty retouching, plastic skin, makeup, golden-hour sunlight, a second light source, a blue rim light, visible hands, text, watermark.

**F7 · SF5′ (shot 5 start frame, hand already on the dial)**
`gpt_image_2_6` · aspect_ratio "9:16" · quality "medium" · resolution "2k" · image_references: P2, P1, N2, L1b
> Insert shot at bedside-table height, 85 mm lens, 45 degrees from the front-right of the MORROW sunrise light on the simple pale oak bedside table, so the brass dial and the engraving face the camera: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It is lit from inside with a warm gold glow, brightest at the bottom of the dome and fading upward. A woman's bare right hand already rests on the brass dial: thumb and index finger gripping the knurled dial from the left, clearly separated, the other three fingers loosely curled below and partly hidden behind the walnut base, the wrist and forearm entering from frame left; pale skin with faint freckles, short unpainted nails, no rings. The hand is small in the lower left of the frame, lit warm by the dome, and does not cover the engraving. Use the third reference image only for her skin tone and freckles. In soft focus behind: the face-down paperback with a plain dark cover with no lettering and the half-full water glass; the phone, if in frame, lies face-down, screen dark. Deep blue-black background. Photographed on a 35 mm cinema camera, natural fine film grain, shallow depth of field. Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: extra or fused fingers, a sixth finger, a hand covering the engraving, extra dials or buttons, any screen on the lamp, a visible power cable from the lamp, warped or misspelled engraving, rings, a lit phone screen, book-cover lettering, text, watermark.

**F8 · EF5′ (shot 5 end frame, edit of F7)**
`seedream_v5_pro` · aspect_ratio "9:16" · resolution "2k" · image_references: F7, P2
> Edit the first reference image. Keep the camera, framing, hand position, fingers and every object exactly the same. Change only two things: the dial and wrist are rotated a few degrees clockwise, the grip unchanged; and the dome is now lit from inside with a soft warm white glow, brightest at the bottom of the dome and fading upward, the brighter light lifting the wall behind, lighting her fingers and the engraved letters.
> Avoid: extra or fused fingers, a change in the number of fingers, warped or misspelled engraving, the lamp changing shape, text, watermark.

**F9 · SF6 (shot 6 start frame, one step from the window)**
`gpt_image_2_6` · aspect_ratio "9:16" · quality "medium" · resolution "2k" · image_references: L1Wb, N1, N2, P2
> Medium shot from behind Nell at shoulder height, 35 mm lens, inside the bedroom from the first reference image, softly lit in warm white by the MORROW lamp. Nell, a woman in her early 30s, pale skin with faint freckles across the nose and cheeks, a small mole on her left cheekbone, slightly uneven dark eyebrows, a straight nose with a small bump on the bridge, tired grey-green eyes, dark brown hair just past the shoulders with a grown-out fringe, loose and slightly tangled from sleep; no makeup; wearing a faded sage-green oversized cotton T-shirt with a slightly stretched crew neck and navy-and-white striped cotton pyjama trousers; no jewellery. She is barefoot, seen from behind, one step from the tall sash window, her right hand rising toward the edge of the curtain, small in frame; her hair messy at the back. The heavy rust-brown linen curtain is closed, with the same narrow gap and its thin cool stripe. At the left edge of frame, soft, the bedside table with the MORROW sunrise light: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It is lit from inside with a soft warm white glow, brightest at the bottom of the dome and fading upward. At right, the bentwood chair with the navy wool coat. Her shadow falls toward the window.
> The only light sources are the MORROW lamp and the cool-white street lamp outside the window. No other lamps, no ceiling light, no moonlight, no daylight, no golden-hour light. Photographed on a 35 mm cinema camera, natural fine film grain, shallow depth of field, slightly imperfect real-world surfaces. Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: her face visible, daylight behind the curtain, ceiling light, a second lamp, extra or fused fingers, text, watermark.

**F10 · EF6 (shot 6 end frame, curtain open, night outside)**
`gpt_image_2_6` · aspect_ratio "9:16" · quality "medium" · resolution "2k" · image_references: F9, L1Wb, L1b, N2, P2 (optional 6th: the failed L1, for the exterior view only, if the lead approves its exterior)
> Same camera position, lens and framing as the first reference image: behind Nell at shoulder height. Nell, a woman in her early 30s, pale skin with faint freckles across the nose and cheeks, a small mole on her left cheekbone, slightly uneven dark eyebrows, a straight nose with a small bump on the bridge, tired grey-green eyes, dark brown hair just past the shoulders with a grown-out fringe, loose and slightly tangled from sleep; no makeup; wearing a faded sage-green oversized cotton T-shirt with a slightly stretched crew neck and navy-and-white striped cotton pyjama trousers; no jewellery. She now stands at the tall sash window, seen from behind, her right hand still holding the edge of the heavy rust-brown linen curtain, her fingers wrapped into the folds of the linen and mostly hidden; the curtain is drawn open to the right and bunched at the right side of the window. The sash window is closed. Through the glass: full night, a cool-white LED street lamp on a post at second-floor height at the upper left of the view, a dark brick building opposite with every window unlit, no signs, no lettering, a blue-black sky with no hint of dawn. The cool blue-white street light rims her hair, shoulders and the window frame. Behind her the room is softly lit warm white by the MORROW lamp at the left edge of frame: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable, lit from inside with a soft warm white glow, brightest at the bottom of the dome and fading upward. The bentwood chair with the navy coat at the right edge. The only light sources are the MORROW lamp and the cool-white street lamp outside the window. No other lamps, no ceiling light, no moonlight, no daylight, no golden-hour light. Photographed on a 35 mm cinema camera, natural fine film grain, shallow depth of field, true-to-life skin texture with pores and fine lines, low-key night exposure with deep blue-black shadows, slightly imperfect real-world surfaces. Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: her face visible, dawn sky, daylight, lit windows opposite, signs, shop fronts, text, watermark, a second lamp, an open sash, extra or fused fingers.

**F11 · SF7 (shot 7 start frame)**
`gpt_image_2_6` · aspect_ratio "9:16" · quality "medium" · resolution "2k" · image_references: N1, N2, L1Wb, P2
> Medium close-up, 50 mm lens, the camera placed against the window wall just beside the uncovered window (the sash closed), looking back into the room at Nell's three-quarter face as she looks out of the window past the camera. Nell, a woman in her early 30s, pale skin with faint freckles across the nose and cheeks, a small mole on her left cheekbone, slightly uneven dark eyebrows, a straight nose with a small bump on the bridge, tired grey-green eyes, dark brown hair just past the shoulders with a grown-out fringe, loose and slightly tangled from sleep; no makeup; wearing a faded sage-green oversized cotton T-shirt with a slightly stretched crew neck and navy-and-white striped cotton pyjama trousers; no jewellery. Her right hand holds the edge of the drawn-open rust-brown linen curtain at the edge of frame, her fingers wrapped into the folds and mostly hidden. Split light: the side of her face toward the window is lit cool blue-white by the street lamp outside, the other side and her hair are rimmed warm by the lamplit room behind her. Behind her, soft and out of focus: the warmly lit bedroom, the unmade bed, and on the bedside table the small MORROW sunrise light: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable, lit from inside with a soft warm white glow, brightest at the bottom of the dome and fading upward. Neutral, sleepy expression, mouth closed.
> Photographed on a 35 mm cinema camera, natural fine film grain, shallow depth of field, true-to-life skin texture with pores and fine lines, freckles, faint under-eye shadows. Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: beauty retouching, looking into the lens, daylight, a third light source, extra or fused fingers, an open sash, text, watermark.

**F12 · SF8 (shot 8 start frame, also the still version of shot 8)**
`gpt_image_2_6` · aspect_ratio "9:16" · quality "medium" · resolution "2k" · image_references: P2, P1, L1Wb
> Hero shot at bedside-table height, 65 mm lens, front view turned slightly to the right so the brass dial and the engraving face the camera. The MORROW sunrise light stands on the simple pale oak bedside table: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It is lit from inside with a soft warm white glow, brightest at the bottom of the dome and fading upward; a soft warm pool on the oak, the engraved letters crisp and readable. The lamp sits in the lower-middle of a vertical frame (its base at about 72% of the frame height); the top 45% of the frame is calm, softly lit wall and out-of-focus room: the unmade oatmeal duvet, the bentwood chair with the navy coat, the closed rust-brown curtain, all warm and soft. Beside the lamp, slightly out of focus: the half-full water glass and the face-down paperback with a plain dark cover with no lettering; the phone, if in frame, lies face-down, screen dark.
> The only light source is the MORROW lamp. Photographed on a 35 mm cinema camera, natural fine film grain, shallow depth of field, slightly imperfect real-world surfaces. Not glossy, not CGI, no bloom halos, no lens flares, no haze.
> Avoid: extra dials or buttons, any screen on the lamp, a visible power cable from the lamp, a second lamp, a lit phone screen, warped or misspelled engraving, text other than the engraving, book-cover lettering, watermark, a person.

### Videos (common settings from §1: `seedance_2_0`, 9:16, 720p, mode std (fallback fast), bitrate_mode high, generate_audio false, genre drama)

**F13 · V1 (shot 1)** · duration 4 · start_image F1 · end_image F2 · image_references P2, P1 · use 0.0–2.5
> Locked-off extreme macro on the lower curve of the frosted glass dome of the MORROW sunrise light: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. The walnut base and its engraving stay below the frame and are never seen. A very slow push-in, about two percent over the whole shot. The amber glow low inside the glass grows smoothly and evenly from a fingertip-sized ember until it fills the lower third of the dome, always brightest at the bottom and fading upward, with no steps or pulses in brightness. The thin cool reflection on the right edge of the glass stays constant. Nothing else moves. Dark room. Real frosted-glass texture, fine film grain.
> Avoid: flicker, pulsing, sparkles, light rays, the glass changing shape, camera shake, any text.

**F14 · V2 (shot 2)** · duration 4 · start_image F3 · image_references L1b, P2, N2 · use 0.2–3.7
> Locked-off wide shot of a dark bedroom at night, camera does not move. A woman sleeps under an oatmeal linen duvet; the duvet rises and falls very slightly with slow breathing. On the bedside table the MORROW sunrise light: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It is lit from inside with a dim deep amber ember glow, brightest at the bottom of the dome and fading upward, the top of the dome still almost dark; its brightness stays exactly the same for the whole shot. The phone on the table lies face-down, screen dark. Outside the window the cool-white street lamp is steady; the building opposite stays dark. No other movement, no other light.
> Avoid: camera movement, the light changing brightness, the person waking or turning, a lit phone screen, flicker, headlights sweeping the ceiling, text.

**F15 · V3 (shot 3)** · duration 6 · start_image F4 · end_image F5 · image_references L1Wb, P2 · use 0.5–5.5 (L1Wb rather than L1b because the render is constant warm light; the darker start comes from the grade)
> One continuous slow lateral dolly to the right along the bedroom's far wall at bedside-table height, constant speed, no shake. At frame left the MORROW sunrise light: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable, lit from inside with a warm gold glow, brightest at the bottom of the dome and fading upward; it leaves frame left in the first second. As the camera travels, objects come into view one after another, each already lit by the lamp's warm light and slightly dimmer the further they are from it: the face-down paperback with a plain dark cover, the phone lying face-down with its white cable trailing off the table edge, the half-full water glass with a warm highlight on its rim, the bare off-white wall, the white radiator and the closed rust-brown curtain with a thin cool blue-white stripe at its gap, and finally the bentwood chair with the navy wool coat in soft warm half-light. The light level stays constant; only the camera moves. Objects stay rigid and in place. Fine film grain, low-key.
> Avoid: the light changing brightness, a moving beam, a spotlight, a light edge sweeping across surfaces, speed changes, handheld shake, objects morphing, new objects appearing, a person, flicker, text.

**F16 · V4 (shot 4)** · duration 5 · start_image F6 · image_references N1, N2, P2 · use 0.0–3.5, slipped so the eyes open at edit 12.5 (target clip 1.5)
> Locked-off close-up, the camera does not move. Nell sleeps on her side in constant warm gold lamplight from just off screen right. After about one and a half seconds her eyes open slowly and calmly, unstartled, no gasp, no jolt. She blinks once, naturally, and her gaze moves toward the warm light just off screen right; she does not look at the camera. Her face stays relaxed, a tiny breath. The light on her face stays exactly the same throughout. Same face, freckles, mole and hair throughout. Natural skin texture, fine film grain, low-key light from the lamp only.
> Avoid: the light changing brightness, exposure pumping, smiling, stretching, sitting up, looking at the camera, eye-blink flutter, face changing identity, hands in frame, flicker, text.

**F17 · V5′ (shot 5)** · duration 4 · start_image F7 · end_image F8 · image_references P2, P1, N2 · use ~0.1–3.1, slipped so the turn lands at edit 14.9
> Locked-off insert. The woman's hand already rests on the small knurled brass dial of the MORROW sunrise light: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. At about half a second her thumb and index finger turn the dial a few degrees clockwise in one small, precise motion, then stay still. As it turns, the glow inside the frosted dome rises smoothly from warm gold to a soft warm white, brightest at the bottom of the dome and fading upward, and the engraved letters on the base catch the light. The hand never leaves the dial; nothing else moves. Fine film grain.
> Avoid: the hand entering or leaving, lifting, pressing instead of turning, extra or fused fingers, the dial moving position, the lamp moving, flicker, flash, warped engraving, text.

**F18 · V6 (shot 6)** · duration 5 · start_image F9 · end_image F10 · image_references L1Wb, N2, P2 · use 0.0–5.0, slipped so the pull completes at edit 19.0 (clip ~1.5)
> The camera follows gently behind her at shoulder height. Nell takes one barefoot step to the window, takes the edge of the heavy rust-brown linen curtain in her right hand and draws it open to the right in one steady pull; the heavy linen slides along the thin black rail and bunches at the side. Through the closed glass: full night, the cool-white LED street lamp at the upper left of the view, the dark brick building opposite with every window unlit, no signs. The cool light rims her hair and shoulders. She stops, keeps hold of the curtain edge and looks out, still. Behind her the room keeps its warm white glow from the MORROW sunrise light at the left edge of frame: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. Natural gait, real weight, fine film grain.
> Avoid: dawn sky, daylight, lit windows opposite, signs, her turning to camera, stretching, the rail breaking, a second curtain, the sash opening, extra limbs, extra fingers, flicker, text.

**F19 · V7 (shot 7)** · duration 5 · start_image F11 · image_references N1, N2, L1Wb, P2 · use 0.0–3.5 (smile ~1.5 = edit 24.0, draw ~2.5 = edit 25.0)
> Locked-off medium close-up. She looks out at the dark street, cool street light on one side of her face, warm room light on the other. At about one and a half seconds a small, dry, private smile at the corner of her mouth, not to the camera. At about two and a half seconds she draws the curtain closed with the hand that is holding it, the linen sliding across the window in one steady movement; as it covers the glass the cool light slides off her face and she is lit only by the warm room. She stays where she is. Behind her, soft and out of focus, the MORROW sunrise light: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable, with a steady soft warm white glow. Same face, freckles, mole and hair throughout. Fine film grain, natural skin.
> Avoid: big smile, teeth, laughing, looking at the camera, the curtain moving by itself, walking away, face changing identity, extra fingers, flicker, text.

**F20 · V8 (shot 8)** · duration 5 · start_image F12 · image_references P2, P1 · use 0.5–4.5 (compare with F12 as a still; keep the one with stable letters)
> A very slow, steady push-in toward the lamp, about three percent over the whole shot, perfectly smooth. The MORROW sunrise light: a smooth frosted opal-glass dome, 14 cm wide and 11 cm tall, sitting flush on a solid oiled walnut base 3 cm tall with softly rounded edges; one small knurled brass dial set into the front of the walnut base, right of center; the word MORROW laser-engraved small and centered on the front of the walnut base in thin uppercase sans-serif letters; no screen, no buttons, no visible cable. It glows a steady soft warm white, brightest at the bottom of the dome and fading upward. Nothing else moves; the room behind stays soft and warm. Fine film grain.
> Avoid: the lamp changing shape, engraving warping, flicker, rack focus, people, text.

### Conditional videos (run only if the trigger fires; each counts against the 2 re-rolls for its shot)

**F21 · V6a (shot 6 fallback, part a)** · trigger: F18 fails on the pull (cloth physics, rushed gait, invented exterior) · duration 4 · start_image F9 · image_references L1Wb, N2, P2 · use 0.0–1.4 (edit 17.5–18.9)
> The camera follows gently behind her at shoulder height. Nell takes one slow barefoot step to the tall sash window and takes the edge of the closed heavy rust-brown linen curtain in her right hand, her fingers wrapping into the folds. She holds it, about to pull. The curtain stays closed, with its narrow gap and thin cool stripe. Behind her the room keeps its warm white glow. Natural gait, real weight, fine film grain.
> Avoid: the curtain opening, daylight, her turning to camera, extra limbs, extra fingers, flicker, text.

**F22 · V6b (shot 6 fallback, part b)** · trigger: used with F21 (alternative without a render: F10 as a still with a 100 → 101% push) · duration 4 · start_image F10 · image_references L1Wb, N2, P2 · use 0.0–3.6 (edit 18.9–22.5)
> Locked-off. She stands still at the window, seen from behind, holding the curtain edge, slow breathing. Through the closed glass the night street stays exactly the same: the cool-white LED street lamp at the upper left of the view, the dark brick building with every window unlit. Nothing else moves. Fine film grain.
> Avoid: camera movement, the curtain moving, dawn sky, lit windows, signs, her turning, flicker, text.

**F23 · V7-alt (shot 7 head-turn fallback)** · trigger: F19 fails on the curtain draw · duration 5 · start_image F11 · image_references N1, N2, L1Wb, P2 · use 0.0–3.5
> Locked-off medium close-up. She looks out at the dark street, cool street light on one side of her face, warm room light on the other. At about one and a half seconds a small, dry, private smile at the corner of her mouth, not to the camera. At about two and a half seconds she turns her face from the window toward the warm room; the cool light leaves her face and she is lit only by the warm room. Her hand stays on the curtain edge. Same face, freckles, mole and hair throughout. Fine film grain, natural skin.
> Avoid: big smile, teeth, laughing, looking at the camera, the curtain moving, walking away, face changing identity, extra fingers, flicker, text.

**F24 · V3-alt (shot 3, start frame only)** · trigger: F15's start/end interpolation morphs objects · duration 6 · start_image F4 · image_references L1Wb, P2 · use 0.5–5.5 · prompt: **identical to F15** (paste unchanged).
