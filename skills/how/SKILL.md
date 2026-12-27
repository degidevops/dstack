---
name: how
description: Explain how code works right now - architecture, runtime flow, data flow, ownership and layering. Use for "how does X work", "walk me through", "where should this live", or before changing unfamiliar code, even if the user does not ask for an explanation. For motivation and history use why.
---

# How

Build a working mental model that someone can act on. A file-by-file summary does not do that; follow behaviour from trigger to effect.

Read only. Do not edit code. Answer in the user's language.

## 1. Scope
State your reading of the question in one line, then proceed. Pick a size:
- Narrow (one function or module): trace it yourself.
- Broad (several modules or services): split into 2-4 angles (e.g. data and state, request path, config, failure handling). Use read-only subagents if the harness has them, otherwise take the angles one at a time.

## 2. Trace
- Start at real entry points: CLI, route, event handler, scheduler, callback.
- Follow calls and data to the side effects: writes, network, orders, messages.
- Note state: who owns it, who mutates it, what runs concurrently.
- Follow the unhappy paths too: errors, retries, timeouts, restarts.
- Read tests and config. If something can be run safely and cheaply, run it to confirm the trace. Never run anything that sends real orders or changes live data.

## 3. Verify
Every claim points to `file:line`. Mark each as **seen** (read or run) or **inferred**. If code contradicts docs or comments, report the code's behaviour and flag the gap.

## Output
1. Short answer (2-4 sentences)
2. Key concepts
3. Flow, as numbered steps; a Mermaid diagram only if it is clearer
4. Where things live
5. Gotchas and failure paths
6. Unknowns, and what would settle each

Drop sections that do not apply. If asked why it is built this way, hand off to why.
