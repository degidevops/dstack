---
name: create-formal-verification
description: Generate a project-local skill that formally verifies the code where a bug costs most and tests reach least. Use for "model-check this race", "prove this invariant", duplicate orders, retries, state machines, concurrency, or risk limits that ordinary tests cannot cover.
disable-model-invocation: true
---
<!-- Adapted from pstack (github.com/cursor/plugins, commit 3f7f415). MIT License, Copyright (c) 2026 Lauren Tan. See the upstream pstack/LICENSE. -->

# Create formal verification

Verify ONE property and leave `<project-root>/.pi/skills/verify-formal-<area>/` (or `<project-root>/.agents/skills/verify-formal-<area>/`) so the next agent can recheck it. Always write to the project-local skills directory, NEVER to the global/user skills directory (`~/.pi/agent/skills/` or `~/.agents/skills/`). Create the directory if it does not exist. Do not change product code unless asked. Answer in the user's language.

## 1. Choose the target
A promise the code makes, where a break does real harm and tests rarely reach the case. Pick the most important, not the easiest. Use how and why, if present, to confirm the promise is intended and not just current behaviour. State the property and the harm in one plain sentence each.

## 2. Choose the tool
- Bad event orderings (retry, timeout, late fill, restart): TLA+ with TLC
- Code behaviour over all inputs (overflow, data structures): a verifier that runs on this language
- No usable verifier: property-based testing of the real code, and call it testing, not proof
- Must hold at every size: a proof assistant

Before relying on a tool, run a minimal command with it on this platform. TLC needs Java and `tla2tools.jar`: `java -cp <path>/tla2tools.jar tlc2.TLC Spec.tla` with a matching `Spec.cfg`. A third-party checker is fine for iteration; confirm important results with TLC.

## 3. Model faithfully
- Each action maps to `file:line`; one atomic step in the model is one atomic step in the code
- Include failures: lost or duplicated messages, timeout, crash, restart
- Write down assumptions, bounds and what is left out
- Check that the interesting states are reachable; a model that cannot move passes everything

## 4. Show it can fail
Break a copy of the model the way the code could break (remove a guard, reorder steps). The checker must report the violation. A check never seen failing proves nothing.

## 5. Read the result
- Violation: retell the trace as short steps in the code's words, then reproduce it against the real code in a safe mode (use verify-<app> if present). Not reproduced means "unconfirmed": check the model.
- Never weaken the property or model to get a pass.
- Pass: it covers this model within these bounds, not the whole system.
- If a statechart skill exists, use it to read the result.

## 6. Write the project skill
Place the skill inside the project root (`.pi/skills/verify-formal-<area>/` or `.agents/skills/verify-formal-<area>/`). Frontmatter (name, description with when to use it), then: property and harm; files and functions covered; model location; one rerun command; tool version; bounds and assumptions; how to tell a real bug from model drift; last synced commit (move it only after confirming the model still matches the code).

## 7. Prove it, then hand off
Follow the new skill once on a scratch change that breaks the property. It must lead the reader to update the model and catch the break; a fixed model does not notice code changes by itself. Revert. Report the target, tool and reason, findings, bounds, rerun command and gaps.
