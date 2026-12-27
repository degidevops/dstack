---
name: teach
description: Make a person truly understand a piece of work by combining how and why into one plain, layered explanation. Use for "teach me this", "help me really understand X", "explain this change or subsystem", or onboarding onto unfamiliar code. Explains only; does not change code.
---

# Teach

The goal is that the person can predict the system's behaviour and change it safely. Answer in their language.

Requires the sibling skills `../how/SKILL.md` and `../why/SKILL.md`.

## 1. Aim
From the conversation, work out why they are asking and what they already know. Ask at most one question, only if the answer would change the explanation.
- About to change it: invariants, side effects, what breaks
- Reviewing it: intent, trade-offs, risky edges
- Debugging it: runtime flow, state, failure paths
- New to it: what it is, the problem it solves, the main flow

Pick the few things they should walk away with. Skip what they clearly know.

## 2. Investigate
Orient yourself, then follow how and why rather than answering from memory. Run them in parallel if the harness can, otherwise how first so why has a code anchor. A small change may need only one.

## 3. Explain in layers
Start with the smallest complete answer, a sentence or two: name the thing, say what it is in general terms, then what it is used for here. Offer the next layer and follow their lead:
1. The problem it solves
2. The mechanism, traced through one concrete example
3. Reasons and trade-offs, where they arise
4. Edge cases and what breaks if changed carelessly

If there is no live person to reply (one-shot run), deliver all the layers in that order.

Keep why's confidence levels (stated / inferred / unknown): "we think" must not become "it is". Keep `file:line` for key claims.

## 4. Draw it up in steps
Use a diagram when it lands faster than words. With three or more moving parts, draw a short series, each adding one part to the last (A to B; then add C; then the return path). Use Mermaid where the harness renders it, otherwise plain text arrows.

## Voice
- Plain spoken language, like explaining to a colleague. Define a term once and keep one name per concept.
- State the concrete mechanism, not a metaphor or a preview of what is coming.
- No lecture theatre: no "key insight" labels, no announcing what is tricky, no forced pauses.
- Do not quiz. Offer a "what happens if..." check only if the person asks to test themselves.
- Reply with the explanation itself, not a report on what you did.
