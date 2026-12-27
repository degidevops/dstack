# dstack

Personal repository for agentic skills, workflows, and core principles designed to build and operate **rigorous AI agents**.

---

## Overview

**dstack** represents a curated stack of skills and operational principles aimed at eliminating sloppy agent behavior, hallucinated progress, and uncontrolled autonomy. It enforces disciplined reasoning, systematic investigation, and verifiable execution across all engineering tasks.

## Core Principles for Rigorous AI Agents

1. **Verify Over Assume**: Never assume state, file existence, or execution success without concrete verification (tool outputs, tests, inspections).
2. **Read Before Modifying**: Fully understand existing context, conventions, and architectural flow before writing or editing code.
3. **Structured Investigation**:
   - Understand **how** things work (architecture, data flow, runtime paths).
   - Understand **why** decisions were made (trade-offs, rationale, constraints) before proposing changes.
4. **Relentless Clarity (No Half-baked Execution)**:
   - When requirements are ambiguous, clarify first. Never guess user intent or implement based on unverified premises.
5. **Least Privilege & Scoped Work**: Keep tool permissions minimal, edits precise, and parallel execution properly isolated.
6. **Self-Correction & Honest Accounting**: Acknowledge failures immediately, inspect logs/traces without hiding errors, and adjust course deterministically.

---

## Repository Structure

```text
dstack/
├── skills/           # Agent skills and operational playbooks
│   ├── create-formal-verification/ # Formal verification generator for critical invariants
│   ├── create-verification/ # Project-local verification skill generator
│   ├── grill/        # Relentless one-question-at-a-time alignment & clarification
│   ├── how/          # Codebase architecture, runtime, and data flow walkthroughs
│   ├── principle-prove-it-works/ # Principle: verify against real artifacts before declaring done
│   ├── statechart/   # TLA+ model checking with TLC & Lean 4 proof visualization to Mermaid
│   ├── teach/        # Deep educational explanations combining mechanism & rationale
│   ├── unslop/       # Writing rules to eliminate AI patterns, jargon, and chatbot slop
│   └── why/          # Rationale, design trade-offs, and historical context analysis
└── README.md         # Repository overview and core principles
```

---

## Skills

- **`create-formal-verification`**: Generate project-local skills to formally verify critical invariants, concurrency, state machines, and retry logic where ordinary tests fail to reach.
- **`create-verification`**: Generate project-local verification skills that drive applications like a real user and capture concrete proof across web, CLI, API, bot, or library.
- **`grill`**: Intensive, step-by-step interview process to drill down from rough ideas to rock-solid requirements before writing a single line of code.
- **`how`**: Deep-dive architectural walkthroughs explaining how subsystems interact, runtime flows, and module ownership.
- **`principle-prove-it-works`**: Operational principle enforcing direct verification on real artifacts (diff, runtime values, actual runs) instead of proxies or self-reports before declaring completion.
- **`statechart`**: TLA+ (TLC) model checking and Lean 4 proof visualization converting state exploration and proof trees into human-readable Mermaid diagrams and audit reports.
- **`teach`**: Layered, comprehensive technical explanations that combine both mechanism (`how`) and motivation (`why`).
- **`unslop`**: Strict text editing discipline to remove AI tells, hollow buzzwords, chatbot cliches, and decorative formatting.
- **`why`**: Root-cause and design-rationale investigations explaining why code was designed in a specific way or why constraints exist.

---

## License

Private / Personal.
