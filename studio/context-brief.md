# Studio context brief

_Last updated 2026-11-30 by lead producer. Read with `lessons-learned.md` and `quality-checklist.md`._

## Goal
Build a portfolio, and the skills behind it, for a business combining **Meta Ads + AI visuals + video production + short-form editing**. Target work: cinematic product ads, natural UGC concepts, social posts, performance ads. Polished, distinctive, believable. Quality over volume.

## Sources this brief is built from
| Source | Status |
|---|---|
| Progress report doc "Отчет за напредъка — AI портфолио спринт (29.11)" (claude.ai artifact Pbz4FDjNzv779mECjXGYs5) | **Read in full.** |
| 10 previous clips from that report | **Inspected**: frame sheets, scene-cut detection, loudness, Whisper transcripts (in Higgsfield sandbox) |
| Original Claude chat with course/training materials, production process, previous feedback | **NOT ACCESSIBLE.** The link was never provided (`[PASTE CHAT LINK HERE]` placeholder). No course principles from it are included here. |
| Remaining ~25 clips, statics, Theo character assets | Not inspected (time/priority). URLs are in the progress report. |

## What we know about previous work (from the report)
- Sprint 29–30 Nov: 7 fictional spec brands (HALFLIGHT streetwear, ORAE perfume, GROUNDWORK coffee, DEWLAB skincare, OVEN NO.9 dessert, LOOPWORK fitness, HIGH MEADOW tea) plus AI influencer "Theo Marlow". ~35 edited clips, all 9:16 720p, 9–19 s.
- Generated on Higgsfield unlimited (free trial, expires **2 Dec 2026, 16:28 Berlin**). Music added in editing. 1080p/upscale not included in unlimited.
- Open user decisions from the report: HALFLIGHT fit-check v1/v2, re-run OVEN "12 a day" (stumble at the start), re-run HALFLIGHT "Night bus" (monotone voice, weak sync), approve HIGH MEADOW, check whether ORAE whisper hook C makes the brand name audible. Open comment: pause Theo talking videos until lip sync is checked.

## Available tools (verified 2026-11-30)
| Tool | Status |
|---|---|
| Higgsfield MCP: image (GPT Image 2.6, Nano Banana Pro, Soul 2.0, Seedream 5 Pro), video (Seedance 2.5 / 2.0, 4–30 s, up to 1080p/4K, native audio), TTS (ElevenLabs, MiniMax…), editing room, upscale | Connected. **Unlimited NOT usable from Claude Code** (server refusal). Paid balance: **3.37 credits**. Quotes: 2K high-quality image = 2 cr; 15 s 1080p Seedance 2.5 video = 240 cr. |
| **Higgsfield free trial (user's email, until 2 Dec)**, usable **only in Claude chat / Cowork / ChatGPT**, 1 image + 1 video at a time | Video: **Seedance 2.5 ≤480p, ≤30 s** · **Seedance 2.0 ≤720p, ≤15 s**. Image: Nano Banana Pro / 2.1 / 2, Seedream 5.0 Pro (≤2K), GPT Image 2 / 2.5 / 2.6 (**Medium, 2K**). Audio: Seed Audio 1.0, Eleven v3, MiniMax Speech 2.8 HD, VibeVoice, Seed Speech. Twice refused from Claude Code (2026-11-30, request IDs 6c0f5f25…, 65b6add9…). ⚠ Auto-renews 2 Dec at 94.80 EUR unless the user cancels (the user's decision). |
| Higgsfield sandbox (ffmpeg, Whisper, ImageMagick) | Usable for **inspecting** media: frames, cuts, loudness, transcripts. |
| Web search | Available for research. |
| This container | Cannot reach the Higgsfield CDN (proxy 403). Use the Higgsfield sandbox to inspect media. |
| CapCut | Not connected. Editing is delivered as written CapCut instructions. |
| Music | No music model in unlimited. Use commercially licensed libraries (Meta Sound Collection, TikTok Commercial Music Library, Epidemic Sound, Artlist). Never use popular tracks without a license. |

## Formats
9:16 video (1080×1920), 4:5 statics (1080×1350). Every campaign must include ads that work **without prices or discounts**.

## Active campaign
`campaigns/morrow/`: MORROW sunrise alarm light. **Fictional brand, portfolio spec work.** Not a real company or product.
