---
name: context-compression-protocol
description: "Gate every context compression on the active compression extension's current recommendation and stay inside recommended spans to avoid refused or invalid compressions."
---

# Context compression protocol

Use this protocol whenever the active environment provides a context-compression tool or extension that gates compression on current recommendations. If no such tooling is available, ignore this skill.

Some recommendation-gated routes refuse any compression span that is not currently recommended: the request fails with a refusal message telling you to query the current compressible ranges and stay within them.

## Procedure

1. Query the compression status or recommendation tool in the same turn (or immediately before) every compression call, and read the current compressible ranges before choosing a span. Tool names and schemas vary by extension; use the status and compression tools exposed in the current environment.
2. Choose a span that lies entirely inside one listed range. Subdividing a listed span into smaller chunks is allowed, and re-folding an already-compressed block to update its summary is allowed.
3. Never infer foldability from message recency, message index, or span size — the recommendation is dynamic and driven by route policy, not by what looks large in context.
4. On a refusal, break the retry loop: do not retry the same span or an adjacent sibling span. Re-query the compression status and re-target. If no recommended range covers what you need to drop, stop calling the compression tool and use subagent delegation or plain summarization instead.

## Verification

- Scripted check: mock the compression status response with a compressible range, then issue a compression inside that range and assert success.
- Scripted check: feed a refusal response for an out-of-bounds span and assert the next tool call queries the compression status, never a second blind compression.
- Replay a recorded refused-compression session and confirm the retry loop does not reappear.
