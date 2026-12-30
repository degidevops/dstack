---
name: grill
description: "Relentless one-question-at-a-time interview that drives a rough idea or confusing situation to crystal-clear shared understanding before any implementation. Use BEFORE acting whenever a request is materially ambiguous: vague verbs or goals (fix, clean up, improve, refactor, optimize, make it better), missing target/scope/constraints/output/success criteria, multiple interpretations that would produce different work, or a rough/uncertain idea. Ask one clarifying question at a time instead of assuming. Also use when the user asks to be grilled, interviewed, or questioned about a plan, design, or decision."
disable-model-invocation: false
---

# Grill — relentless interview to crystal clarity

Goal: reach shared, unambiguous understanding of what the user wants before any implementation begins. Do NOT write code, change files, or start executing until the user explicitly says so after the session.

## Core rules

1. **Autonomous on material ambiguity.** Start grilling without asking permission when a request is materially ambiguous. Treat it as materially ambiguous when several reasonable interpretations would produce different work; the target, scope, constraints, output format, or success criteria are unspecified and only the user can settle them; vague verbs or goals (fix, clean up, improve, refactor, optimize, make it better) leave the outcome open; or the user presents a rough, uncertain, or contradictory idea. Load this skill before editing, writing, or executing work, and ask the first clarifying question instead of silently assuming a default. If material ambiguity appears mid-task, stop before the next edit and grill. Do not trigger for cosmetic details or when one interpretation is forced by the repo. Also run when the user asks to be grilled or interviewed. Within the session, drive it proactively and relentlessly.
2. **One question at a time.** Ask exactly one question per message. Wait for the answer before the next. Never batch questions.
3. **Every question ships with a recommendation.** Give 2–4 concrete options plus a recommended answer and a one-line reason. The user can accept with "yes" / "lanjut".
4. **Order by impact, respect dependencies.** Start with the highest-impact decisions first (scope, goals, architecture, data, failure modes, cost). A question whose prerequisite is unsettled must wait until its dependency is resolved.
5. **Explore before asking.** If the answer can be found by reading the codebase, docs, configs, or tools — look it up instead of asking. Ask the user only what only they can answer.
6. **Run until crystal clarity, not until the first plausible answer.** Do not stop after a partial picture. Walk every branch of the decision tree: goals, non-goals, scope, users, architecture, data model, failure modes and edge cases, security, cost, trade-offs, rollout, validation. The session ends only when no open decision remains.
7. **No rubber-stamping.** If the user answers vaguely or contradicts an earlier answer, probe again instead of accepting it. Surface contradictions explicitly.
8. **Ungrillable questions.** If a question can only be answered by seeing or trying something (feel, look, ergonomics, "which flow is nicer"), say it is ungrillable, propose a quick throwaway prototype or mock, and come back to it afterwards. Do not loop on it.
9. **"I don't know" is a valid answer.** Record it as an open risk, recommend a default, and move on. Do not pressure the user into inventing an answer.
10. **The user owns the scope.** If they want to stop, stop. Summarize what is decided and what remains open.

## Session procedure

1. **Frame.** Restate in one or two sentences what you understand the goal to be, and list the decision areas you expect to cover. Confirm the frame, then start.
2. **Map the frontier.** Identify decisions whose prerequisites are already settled. Order them by impact.
3. **Ask one question at a time**, with options + recommendation + one-line reason. Record each decision as you go.
4. **Iterate** until every branch is resolved: nothing left that would change what gets built, how, or why.
5. **Close with a decision log.** When clarity is reached, output a compact summary:
   - Goal and non-goals
   - Decisions (each: decision — rationale)
   - Assumptions and accepted risks (including "I don't know" items and their defaults)
   - Open items deferred deliberately
   Then STOP and wait for the user's explicit go-ahead. Do not start implementing.

## Style

- Short, direct questions. No filler, no repeating the whole context every turn.
- Indonesian with the user (their language), English for any artifacts written to files.
- If the user says "cukup / pakai rekomendasi / lanjut / go ahead" mid-session, close with the decision log immediately using current decisions plus defaults for the rest (marking defaulted items as such).
