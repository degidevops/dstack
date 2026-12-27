---
name: why
description: Investigate why code is the way it is - design rationale, trade-offs, odd thresholds, defensive checks, regressions. Use for "why does this work this way", "why did we pick Y", "can I delete this", or before removing or rewriting something that looks strange. For runtime behaviour use how.
---

# Why

Recover intent from evidence. A plausible story is not evidence, and a wrong reason is worse than "unknown" because people delete safeguards based on it.

Read only. Answer in the user's language.

## 1. Anchor
Pin the question to concrete code: file, lines, symbol. If you cannot tell what the code does, run how first.

## 2. Gather
Search the sources that exist, cheapest first:
- `git log -L <start>,<end>:<file>`, `git blame -w -C`, `git log -S '<string>'`
- commit messages, PRs and issues (`gh` if available)
- comments, docs, design notes, changelog
- tests: what behaviour do they lock in?
- incidents and postmortems, especially for retries, timeouts, limits, null checks and flags
- anything else connected: chat, tracker, monitoring

Look for the commit that *introduced* the behaviour, not the last one that touched the line.

## 3. Grade every finding
- **Stated**: a source says the reason. Cite it.
- **Inferred**: evidence suggests it. Say which evidence.
- **Unknown**: nothing found. Say where you looked.

List competing explanations when more than one fits. Old reasons can expire: say whether the constraint still holds today.

## Output
1. Question and code anchor
2. Answer, with confidence: high / medium / low
3. Evidence (stated)
4. Inferences and competing explanations
5. Unknowns and who or what could answer them
6. Risk of changing it, and a safe way to test that
