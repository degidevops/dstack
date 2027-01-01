---
name: dstack-mode
description: "Master engineering orchestrator and execution playbook for dstack. Enforces disciplined reasoning, operational principles, investigation workflows, and multi-agent orchestration across all tasks. Use when starting complex engineering work or when asked to run dstack-mode."
---

# dstack-mode — Rigorous Agent Orchestrator

`dstack-mode` is the master execution playbook for building and operating rigorous, hallucination-free AI agents. It integrates foundational operational principles, structured investigation, multi-agent orchestration, and verifiable proof of completion.

## Loading dstack skills

Some skills are hidden from automatic selection on purpose.
When this playbook routes to one, read `<name>/SKILL.md` from the
directory that contains this skill's folder, then follow it.
Do not skip a step because the skill is not in your skill list.
This also applies when a loaded skill refers to another one.

## Core Directives

1. **Verify Over Assume**: Never assume state, file existence, or execution success without concrete verification (`principle-prove-it-works`).
2. **Read Before Modifying**: Fully understand context, runtime flow, and conventions before proposing or applying changes (`how`, `why`).
3. **Structured Investigation First**: Clarify ambiguous requirements relentlessly before writing code (`grill`).
4. **Isolate and Parallelize Safely**: Delegate through the active harness's subagents or parallel workers with explicit file scopes and worktree isolation (`principle-separate-before-serializing-shared-state`).
5. **No Slop & No Fluff**: Communicate with direct, active, unpadded technical precision (`unslop`, `no-comments`, `no-prose`).

---

## Lifecycle & Playbook Routing

Execute tasks according to their lifecycle phase, loading the relevant principles and skills:

```text
Pre-Planning / Context ──────► Clarification / Planning ────► Investigation ────► Architecture
        │                               │                             │                 │
    [recall]                     [grill, reframe]                 [how, why]    [model-the-domain]
                                                                                [boundary-discipline]
                                                                                [foundational-thinking]
                                                                                          │
Quality Gate / Hygiene ◄───── Verification / Hand-off ◄──── Implementation ◄──────────────┘
        │                               │                             │
 [no-comments, no-prose]         [prove-it-works]              [build-the-lever]
                                 [create-verification]         [sequence-verifiable-units]
                                 [statechart, test-behavior]   [subtract-before-you-add]
```

### Phase 0: Context Recovery (When Resuming)
- When starting or resuming work on an ongoing feature or bug, run **`recall`** to rebuild context from prior sessions, git logs, and issue history before making changes.

### Phase 1: Clarification & Alignment
- When requirements are ambiguous or decisions carry high architectural impact, run **`grill`** and **`reframe`**.
- Use **`reframe`** to identify the canonical engineering vocabulary and borrow proven patterns from neighboring fields before modeling.
- Do not begin code modification until the user explicitly approves the decision log.
- Apply **`principle-never-block-on-the-human`** for reversible exploration and prototyping, but align on irreversible changes.

### Phase 2: Codebase Investigation & Rationale
- Trace runtime behavior, data flows, and entry points with **`how`**.
- Uncover historical rationale, trade-offs, and past regressions with **`why`**.
- Synthesize layered technical understanding for the operator with **`teach`**.

### Phase 3: Architecture & Domain Modeling
Before modifying logic or introducing new state:
- **`principle-foundational-thinking`**: Define core data structures and types first.
- **`principle-model-the-domain`**: Represent domain states with state machines or discriminated unions. Make invalid states unrepresentable.
- **`principle-type-system-discipline`** & **`typescript-best-practices`**: Brand semantic primitives, parse external input at boundaries, and maintain zero untyped `as` casts.
- **`principle-boundary-discipline`**: Concentrate input parsing and error handling at boundaries; keep internal functions pure.
- **`principle-redesign-from-first-principles`**: Redesign as if the requirement were foundational; never just bolt on symptom guards.
- **`principle-exhaust-the-design-space`**: For novel UI or architectural patterns, compare 2–3 side-by-side prototypes first.
- **`principle-experience-first`**: Put user and operator experience before implementation convenience; design interactions from user ergonomics down to plumbing.

### Phase 4: Implementation & Refactoring
- **`principle-subtract-before-you-add`**: Eliminate dead code, redundant wrappers, and obsolete validators before adding new logic.
- **`principle-laziness-protocol`**: Bias toward minimal diffs. Consolidate logic into single sources of truth.
- **`principle-minimize-reader-load`**: Collapse single-caller wrappers and shrink mutable state scope.
- **`principle-sequence-verifiable-units`**: Break work into small, independently testable brackets. Keep tests green at every step.
- **`principle-migrate-callers-then-delete-legacy-apis`**: Migrate callers and delete old internal APIs in the same wave.
- **`principle-outcome-oriented-execution`**: Move directly toward the target architecture during multi-step migrations; avoid half-baked intermediate abstractions.
- **`principle-make-operations-idempotent`**: Design operations to converge to the same correct state regardless of retries or restarts.
- **`principle-build-the-lever`**: For non-trivial or repetitive tasks, build deterministic scripts, generators, or codemods rather than performing manual edits.

### Phase 5: Debugging & Root-Cause Resolution
- **`principle-fix-root-causes`**: Trace symptoms to their origin. A guard is only valid if the state it catches is legitimate. Never mask errors.
- **`principle-attack-the-premise`**: When two or more fixes for the same issue fail, stop and challenge the underlying premise.
- **`principle-explain-the-number`** & **`benchmark-checklist`**: Validate every performance measurement against hardware limiters and rule out noise or cached runs.

### Phase 6: Multi-Agent Orchestration
When a task is large enough to parallelize or requires independent audit, choose the delegation mode based on task shape. Use the active harness's delegation capabilities when available; if it has none, work sequentially or use the smallest available isolation.
- **Rule Definition**: Define project-local roles with least-privilege tool allowlists and explicit scope/output contracts. Use the active harness's built-in roles when they fit; define a project role when a role will be reused.
- **Task Delegation & Mode Routing**:
  - **1–3 Quick, Self-Contained Checks / Edits** (narrow scope) $\to$ delegate to a single subagent or worker. In interactive sessions, prefer background execution when supported; collect, cancel, and resume failed or cancelled runs using the harness's run controls. Do not use single delegation for multi-file batches or scans $>3$ items.
  - **Multi-File Audits, Batch Investigations (>3 items), or Map-Reduce Reports** $\to$ use a fan-out workflow with a final reduce stage; keep the lead thread responsive with journaled state when supported.
  - **Feature Implementation, Multi-Step Engineering, or Interdependent Modules** $\to$ use a coordinated team or worker graph with shared task tracking, dependency tracking, file scopes, and worktree isolation; prefer background execution in interactive sessions when supported.
- **Concurrency & Safety Guardrails**:
  - Apply **`principle-separate-before-serializing-shared-state`**: Never assign overlapping files to parallel agents; isolate writers with git worktrees or distinct file scopes.
  - Apply **`principle-guard-the-context-window`**: Offload bulk exploration/payloads to workers; keep dense, scannable summaries in the lead thread.
  - Delegated workers may nest further delegation up to the active harness's configured depth limit without gaining lead-only tools.
  - Never auto-merge team branches: leave merge decisions to operator review.

### Phase 7: Verification & Quality Gate (Definition of Done)
Before declaring any task complete:
- **`principle-prove-it-works`**: Mandatory gate. Verify on the real artifact (run the application, inspect database state, read the actual runtime value, review `git diff`). Never accept "it compiles" or self-reports. Scripted/fake-model tests support verification but do not replace running the real harness/runtime and, for model-facing behavior, a real model.
- **`principle-test-behavior-not-implementation`**: Assert what external consumers observe, not private helpers or call order.
- **Automated Verification**:
  - User-facing flows $\to$ Generate or run **`create-verification`** / **`maintain-verification`**.
  - Concurrency, invariants, state machines $\to$ Generate or run **`create-formal-verification`** / **`maintain-formal-verification`** (visualized with **`statechart`**).
- **Code & Prose Hygiene**:
  - Encode recurring manual lessons into tests, types, or linter rules with **`principle-encode-lessons-in-structure`**.
  - Clean redundant comments and workarounds with **`no-comments`**.
  - Prune agent-facing instructions and convert enforceable rules into tests/types with **`no-prose`**.
  - Format all communications and documentation with **`unslop`**.

### Phase 8: Telemetry & Self-Evolution Integration (Optional)
When the project includes a telemetry or self-evolution pipeline:
- Capture session anomalies and corrections out-of-band into the project's telemetry ledger; telemetry writes must not block the task.
- Run deterministic benchmarks and cluster signals before synthesizing proposals. Route proposals through separate research, planning, and review roles, with a headless fallback when interactive review is unavailable.
- Apply proposals only under worktree isolation and explicit safety or constitutional gates.
- Mirror agent role contracts into the repository's agent specs and verify them with the project's test suite and verification skill.
