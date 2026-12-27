# dstack

Unified engineering stack for building and operating **smart, rigorous, hallucination-free AI agents**. It combines foundational operational principles, structured reasoning skills, and custom agentic tools & applications into a cohesive ecosystem.

---

## Mission & Overview

**dstack** eliminates sloppy agent behavior, unverified assertions, and uncontrolled autonomy. Rather than treating an AI agent as a black-box generator, `dstack` treats agentic execution as an engineering discipline that demands:
- Deterministic verification on real artifacts over speculative optimism.
- Relentless clarification and structured problem investigation.
- Isolated, least-privilege multi-agent orchestration.
- Continuous runtime signal recording and evaluation.

---

## Architecture

The repository is structured into two complementary pillars: **Applications / Tools** (`apps/`) and **Skills & Principles** (`skills/`), unified by the master orchestrator **`dstack-mode`**.

```text
dstack/
├── apps/                                 # Custom agentic tools & harnesses (git submodules)
│   ├── pi-swarm-suite/                   # Multi-agent swarm orchestration suite for pi
│   └── mcness/                           # Context evaluation harness & signal recording suite
│
├── skills/                               # Operational skills, principles & playbooks
│   ├── dstack-mode/                      # Master engineering orchestrator & execution playbook
│   ├── benchmark-checklist/              # Performance measurement validation checklist
│   ├── create-formal-verification/       # Formal verification generator for critical invariants (TLA+/Lean)
│   ├── create-verification/              # Project-local verification skill generator
│   ├── grill/                            # Relentless one-question-at-a-time alignment & clarification
│   ├── how/                              # Codebase architecture, runtime, and data flow walkthroughs
│   ├── maintain-formal-verification/     # Upkeep and sync loop for formal verification models
│   ├── maintain-verification/            # Upkeep loop for project verification skills and feature maps
│   ├── no-comments/                      # Audit comments, eliminate symptom guards, encode constraints
│   ├── no-prose/                         # Audit agent prose, replace text rules with code/types/lints
│   ├── principle-*/                      # 25 core operational principles (see below)
│   ├── recall/                           # Rebuild working context from prior sessions & git state
│   ├── reframe/                          # Calibrate expert terminology & borrow neighboring patterns
│   ├── statechart/                       # TLA+ model checking & Lean 4 proof visualization to Mermaid
│   ├── teach/                            # Deep educational explanations combining mechanism & rationale
│   ├── typescript-best-practices/        # Concrete TypeScript type system & architectural patterns
│   ├── unslop/                           # Writing rules to eliminate AI patterns, jargon, and chatbot slop
│   └── why/                              # Rationale, design trade-offs, and historical context analysis
│
├── AGENTS.md                             # Repository-level guidelines for AI agents
└── README.md
```

---

## Apps & Tools (`apps/`)

Custom tools and runtimes maintained as submodules to empower agent capabilities:

### 1. [`pi-swarm-suite`](apps/pi-swarm-suite)
Advanced multi-agent coordination and swarm orchestration extension for `pi`:
- **Role Definition (`swarm_agent`)**: Define least-privilege, project-local subagents dynamically.
- **Independent Delegation (`swarm_delegate`)**: Parallel execution of independent audit, test, and research tasks.
- **Team Coordination (`swarm_team`)**: Multi-agent task graph with dependency tracking, git worktree isolation, plan approval, and review gates.
- **Fan-Out Workflows (`swarm_workflow`)**: Declarative map-reduce multi-stage pipelines with journaled state and resumable execution.

### 2. [`mcness`](apps/mcness)
Evaluation harness and telemetry recorder for agentic execution:
- **Signal Recording**: Capture prompt/cache telemetry, tool-call metrics, and contextual efficiency signals.
- **Context Management Benchmarking**: Verify compression efficacy, token savings, and retention of critical task objectives.
- **Harness & Sanity Testing**: Continuous integration testing for agent skills, extensions, and workflows.

---

## Core Principles for Rigorous AI Agents

`dstack` houses 25 foundational principles under `skills/principle-*`:

1. **Verify Over Assume**: Never accept "it compiles" or self-reports. Validate directly on the real artifact (`principle-prove-it-works`).
2. **Read Before Modifying**: Trace mechanisms (`how`) and uncover historical rationale (`why`) before touching code.
3. **Structured Clarification**: Relentlessly clarify ambiguous requirements one question at a time before implementation (`grill`, `reframe`).
4. **Foundational Thinking**: Shape data structures and core types before writing logic (`principle-foundational-thinking`).
5. **Model the Domain**: Represent domain states with state machines and discriminated unions; make invalid states unrepresentable (`principle-model-the-domain`).
6. **Type System Discipline**: Reject impossible states and parse external data strictly at boundaries (`principle-type-system-discipline`, `typescript-best-practices`).
7. **Boundary Discipline**: Concentrate input parsing and error handling at edges; keep internal functions pure (`principle-boundary-discipline`).
8. **Redesign from First Principles**: Redesign as if new requirements were foundational; never just bolt on symptom guards (`principle-redesign-from-first-principles`).
9. **Exhaust the Design Space**: Build and evaluate 2–3 side-by-side prototypes when exploring novel design spaces (`principle-exhaust-the-design-space`).
10. **Experience First**: Prioritize user and operator ergonomics over implementation convenience (`principle-experience-first`).
11. **Never Block on the Human**: Proceed autonomously on reversible decisions; align on irreversible ones (`principle-never-block-on-the-human`).
12. **Root-Cause Resolution**: Fix faults at their source rather than masking symptoms (`principle-fix-root-causes`).
13. **Premise Invalidation**: When two or more fixes for an issue fail, stop and challenge the underlying assumption (`principle-attack-the-premise`).
14. **Explain the Number**: Validate every performance metric against hardware limiters and rule out noise (`principle-explain-the-number`, `benchmark-checklist`).
15. **Subtract Before Adding**: Eliminate dead code, obsolete validators, and redundant wrappers first (`principle-subtract-before-you-add`).
16. **Laziness Protocol**: Bias toward deletion, minimal diffs, and single sources of truth (`principle-laziness-protocol`).
17. **Minimize Reader Load**: Collapse single-caller wrappers and shrink mutable scope (`principle-minimize-reader-load`).
18. **Sequence Verifiable Units**: Break multi-step work into small, independently testable brackets (`principle-sequence-verifiable-units`).
19. **Migrate Callers Then Delete Legacy**: Migrate callers and drop old internal APIs in the same wave (`principle-migrate-callers-then-delete-legacy-apis`).
20. **Outcome-Oriented Execution**: Move directly toward target architecture during migrations without half-way cruft (`principle-outcome-oriented-execution`).
21. **Build the Lever**: Build deterministic scripts, generators, or subagent workflows for non-trivial tasks (`principle-build-the-lever`).
22. **Safe Parallel Isolation**: Isolate writers with git worktrees and distinct file scopes before introducing locks (`principle-separate-before-serializing-shared-state`).
23. **Guard the Context Window**: Offload bulk payloads to subagents; keep dense summaries in the lead thread (`principle-guard-the-context-window`).
24. **Idempotence**: Operations must converge to the same correct state across retries and crashes (`principle-make-operations-idempotent`).
25. **Test Behavior, Not Implementation**: Assert what external consumers observe, not private helpers or call order (`principle-test-behavior-not-implementation`).
26. **Encode Lessons in Structure**: Turn recurring manual lessons into types, linter rules, or tests rather than prose (`principle-encode-lessons-in-structure`).
27. **High Signal, Zero Slop**: Eliminate AI conversational filler, comment clutter, and unenforced text rules (`unslop`, `no-comments`, `no-prose`).

---

## Master Orchestrator: `dstack-mode`

Invoke **`dstack-mode`** (`/dstack-mode`) for complex engineering tasks. It routes tasks through disciplined lifecycle phases:
0. **Context Recovery**: Rebuild working context when resuming work (`recall`).
1. **Clarification & Alignment**: Relentless scoping & domain terminology calibration (`grill`, `reframe`).
2. **Investigation**: Tracing mechanism (`how`) and intent (`why`).
3. **Architecture & Domain Modeling**: (`foundational-thinking`, `model-the-domain`, `boundary-discipline`, `type-system-discipline`, `typescript-best-practices`).
4. **Implementation**: Minimal diffs and structural levers (`subtract-before-you-add`, `laziness-protocol`, `build-the-lever`, `sequence-verifiable-units`).
5. **Debugging & Root Cause**: Deep root-cause tracing (`fix-root-causes`, `attack-the-premise`, `explain-the-number`, `benchmark-checklist`).
6. **Swarm Execution**: Multi-agent delegation via `pi-swarm-suite` (`swarm_delegate`, `swarm_team`, `swarm_workflow`).
7. **Verification & Quality Gate**: Direct proof on real artifacts (`prove-it-works`, `create-verification`, `create-formal-verification`, `statechart`, `no-comments`, `no-prose`, `unslop`).
8. **Telemetry & Self-Evolution**: Out-of-band benchmark validation and environment mutation via `mcness`.

---

## Getting Started & Submodule Initialization

To clone `dstack` with all associated applications and tools:

```bash
git clone --recurse-submodules https://github.com/degidevops/dstack.git
```

If already cloned without submodules:

```bash
git submodule update --init --recursive
```

---

## License

Private / Personal.
