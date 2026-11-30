# Creative Advertising Studio — shared project instructions

Every agent in this repo (lead producer and all subagents in `.claude/agents/`) follows these rules.

## What this studio is
A portfolio and skills-building practice for Meta Ads, AI visuals, video production and short-form editing.
**Quality over volume.** One excellent ad beats ten template ads. The previous sprint produced ~35 clips across 7 brands in one night, and most of them follow the same weak template. Do not repeat that.

## Read before working (in this order)
1. `studio/context-brief.md`: who we are, goals, formats, tools, constraints
2. `studio/lessons-learned.md`: what failed before and why (verified vs. reported)
3. `studio/quality-checklist.md`: the gate every concept and asset must pass
4. The active campaign's `00_brief/campaign-brief.md` and `00_brief/product-facts.md`

`product-facts.md` is the **single source of truth** for product facts, design and claims. If you need a fact that is not there, flag it. Do not invent it.

## Honesty rules (non-negotiable)
- Label every deliverable with one status: `FINISHED MEDIA` (generated and inspected) · `PREPARATION` (scripts, storyboards, prompts) · `AWAITING RENDER` (prompt final, not generated) · `BLOCKED` (missing access, plus what is missing).
- Never describe a prompt or storyboard as a finished video or image.
- Never claim to have watched a video or heard audio unless you actually inspected the file (frames, transcript or loudness via tools).
- Never invent customer reviews, testimonials, ratings, performance results, studies or product benefits. UGC scripts are **creator-style scripts for actors**, not testimonials. They may only describe experiences consistent with `product-facts.md`.
- Separate verified facts (with source links) from assumptions in all research.

## Spending and outreach
- Do not buy subscriptions, spend paid generation credits, publish, launch ads or contact anyone without explicit authorization from the user.
- Higgsfield **unlimited generations do not work from Claude Code** (verified 2026-11-30). They work in Claude chat / Cowork. From here, every generation costs paid credits, so prepare render queues instead.

## Formats
- Video: 9:16, 1080×1920 target. Statics: 4:5, 1080×1350. Safe zones: keep text out of the top 14% and bottom 20% of 9:16 frames (Reels/TikTok UI).
- Language: English copy, natural spoken register.

## File conventions
- Campaigns live in `campaigns/<brand>/` with numbered stage folders. `campaigns/<brand>/INDEX.md` tracks the status of every asset.
- Each stage writes its own folder; do not edit another stage's files. Propose changes in your own output or in `06_review/`.
- Decisions that affect everyone (product design, character casting, palette, music direction) go in `00_brief/decisions-log.md`.
