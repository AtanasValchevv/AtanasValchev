# MORROW: campaign index

> ⚠ FICTIONAL BRAND, portfolio spec work. Render queue (hand-off to Claude chat): [MORROW — Render Queue](https://claude.ai/artifact/4d6tLHidZqobWYLGfwnpXe)

Status key: **FINISHED MEDIA** (generated and inspected) · **PREPARATION** (on paper) · **AWAITING RENDER** (prompt final) · **BLOCKED**

## Finished media (inspected)

**Flagship rough cut v2: current** (30 s, 1080×1920, 24 fps, all 8 shots real clips, text burned in, **no music yet**): https://d2ol7oe51mr4n9.cloudfront.net/user_3AIgCd2HbW25vWN0Ma10sKgPyrH/4b901b34-d695-41cf-bd85-3c3effc54e2b.mp4. Built with `studio/tools/assemble_cut.sh` from `05_production/flagship-roughcut-v2.tsv` + `flagship-supers.tsv`. Cuts verified at 2.5/11/14.5/17.46/22.5/26 s. Review round 2 (final) in progress.

Earlier: rough cut v1 (stills for shots 2, 4, 7): https://d2ol7oe51mr4n9.cloudfront.net/user_3AIgCd2HbW25vWN0Ma10sKgPyrH/f8afe7c4-4553-457b-b128-561699345c8e.mp4

| ID | Asset | Job ID | Verdict |
|---|---|---|---|
| P1 | Product hero, unlit (1:1) | d5cdb9ba-ffbf-4b21-a28a-c252be485bdd | PASS, locked |
| P2 | Product hero, lit gold (1:1) | a35f9dcb-aee8-47d9-b4a2-324895461d5f | PASS, locked |
| N1 | Nell portrait (3:4) | ab335c32-e747-401c-a94f-6e28ae60c622 | PASS, locked |
| N2 | Nell character sheet (16:9) | a250a0c0-9a17-46b7-a6bf-56cbd9669190 | PASS, locked (avoid close hand shots) |
| L1 | Bedroom night plate v1 | 856f3448-40bb-4aa8-b8e2-3543f811a041 | FAIL: curtain open (story needs it closed) |
| L1W | Bedroom full-light plate v1 | 89e332c6-2292-42fb-a52a-4e04da1eb995 | FAIL: room barely brightens |
| L1b | Bedroom night plate, curtain closed | f43e66b3-bcec-45f5-a158-6cfff134b39a | PASS, locked |
| L1Wb | Bedroom full warm light | 7bba3442-1ef8-45be-a0a1-ae5bbbaa6c91 | PASS, locked |
| F1 | Flagship shot 1 start frame | b4011229-8098-4b18-8307-792a3877793b | PASS |
| F2 | Flagship shot 1 end frame | 3c036bf4-5d0a-4beb-bc24-fca66d3ae88a | FAIL: brass dial vanishes vs F1 (continuity); redo as F2b |
| F2b | Shot 1 end frame (redo) | 5bb574d9-fad9-464c-9f7e-0b2c0dcd68a4 | PASS |
| F3 | Shot 2 start frame | e36a9bc0-239d-40f1-8461-8207d5085cbe | PASS |
| F4 | Shot 3 start frame | 81444413-d0f9-4050-a9a0-c99175ae991c | PASS |
| F6 | Shot 4 start frame | 1e65114c-bd09-4ff8-8605-efb607846f99 | PASS |
| F7 | Shot 5 start frame (hand on dial) | 346f859a-7bb2-4545-8f73-d49f8310b507 | PASS |
| F5 | Shot 3 end frame | 66f002fc-c433-40bc-b0d1-561639c04e42 | PASS |
| F8 | Shot 5 end frame (dial turned, white) | 4d2633f8-e6b7-4223-a7c0-30c7a49e97c1 | PASS |
| F9 | Shot 6 start frame | b8d8fc91-c4d9-4de6-910c-506efffca853 | PASS |
| F10 | Shot 6 end frame (curtain open, night) | 6d6d6eef-71b3-4447-baf7-b5d126a61e01 | PASS |
| F11 | Shot 7 start frame | cb579ec6-6389-449e-a185-8cca20c42c21 | FAIL: crouching pose (knee in frame), face gaunter than N1; redo F11b |
| F12 | Shot 8 hero frame / still | d454cff1-3076-4292-92cf-0e53fb000729 | PASS |
| F11b | Shot 7 start frame (redo) | 98ac22cf-eaf4-4d19-a42c-6aaa19b64439 | PASS |
| F15 | **Video** shot 3, dolly (6 s, 720p, 24 fps) | d43cdcb7-aa25-43f5-8381-96d3875a768f | PASS (frame sheet) |
| F17 | **Video** shot 5, dial turn (4 s) | a04f0d4b-3be6-4fa1-a8bf-3822f3dccfcf | PASS (frame sheet) |
| F18 | **Video** shot 6, curtain (5 s) | 44ffed59-0a67-448d-80ac-c07e3f78f18b | PASS (trousers read plain grey, not striped) |
| F13 | **Video** shot 1, ember grows (4 s) | b6c92e62-4617-4cca-93c1-0a34bbd66345 | PASS (frame sheet) |
| F14 | **Video** shot 2, sleeping room (4 s) | 4182b8b7-96f4-4e1e-9502-8ea2c39e9638 | PASS |
| F16 | **Video** shot 4, eyes open (5 s) | 11af7ea1-b5f2-4c5a-bb0d-8bb6ad4c1f9d | PASS (eye crops: opens ~1.8 s, one blink) |
| F19 | **Video** shot 7, smile + curtain (5 s) | dcf59521-f4ae-4bfc-96ea-0df1927e455f | PASS (curtain crosses the lens; used as a wipe) |
| F20 | **Video** shot 8, hero push-in (5 s) | 87096ce3-8c59-4312-b1c5-1017af0b963e | PASS (engraving stable at 0.2/2.5/4.9 s) |

## Awaiting render
| ID | Asset | Where |
|---|---|---|
| F2b, F3–F12 | Flagship start/end frames | Render Queue, Round 2 (READY) |
| F13, F14, F16 | Flagship video clips, shots 1, 2, 4 | Render Queue, Round 3 (READY) |
| S1–S6 | Static 4:5 plates | Render Queue, Round 4 (READY); typeset with `studio/tools/compose_static.sh` + `03_statics/layouts/` |
| Music | Licensed track for the flagship | BLOCKED: needs a licensed library (user's account) |
| UGC, Perf #1, Perf #2 | Videos | `05_production/other-videos.md` (after flagship passes) |
| S1–S6 | 4:5 statics | `05_production/statics-prompts.md` |

## Preparation (on paper)
| Stage | File |
|---|---|
| Brief, product facts, decisions | `00_brief/` |
| Research | `01_research/research.md` |
| Directions (wave 1) | `02_directions/directions.md` |
| Directions (wave 2) | `02_directions/wave-2.md` (in progress) |
| Static copy | `03_statics/statics-copy.md` |
| Scripts, captions, headlines | `04_scripts/` |
| Production package | `05_production/` |
| Reviews | `06_review/` |

## Open items / blockers
- Original Claude chat with course materials: **not provided**, so course principles are missing from `studio/`.
- "Out of Focus" (Perf #1): claims on hold until the Sleep Foundation sleep-inertia page is checked directly.
- Higgsfield unlimited works only in Claude chat / Cowork. Trial ends 2 Dec 16:28 Berlin (auto-renews at 94.80 EUR unless cancelled; the user's decision).
- Music: commercially licensed library track needed (not generated).

## Next actions
1. Inspect L1b / L1Wb → lock the room.
2. Apply the flagship review fixes → write Round 2 (flagship shots) as READY.
3. Render → inspect the flagship (frames, cuts, audio) → revise (≤2 rounds).
4. Then the other videos and statics, then wave 2.
