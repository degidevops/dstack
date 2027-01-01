---
name: no-prose
description: "Audit unstructured agent-facing prose, replace enforceable rules with code, types, lints, and tests, and prune remaining text. Use when auditing or pruning agent-facing prose."
disable-model-invocation: true
---

# No prose

Audit unstructured agent-facing text in scope, replace enforceable rules with executable code, types, lints, or tests, and keep only prose that proves essential value.

Scope defaults to the repository root, or to the directories and files the caller names.

## 1. Inventory and classify

List every unstructured agent-facing file in scope, including `AGENTS.md`, agent-facing skill and role files, and architecture or specification docs. Record byte sizes before and after edits. Classify each individual claim into:
- Restates existing code, types, or tool schemas.
- Mechanically enforceable via linter, compiler, runtime assert, or test.
- Irreducible operational or policy judgment call.

## 2. Enforce first and delete dead prose

Apply the **principle-encode-lessons-in-structure** skill before pruning any prose.

1. **Delete restatements**: Remove claims that restate code, types, package scripts, or rules an existing linter or compiler check already enforces.
2. **Convert enforceable claims**: Convert remaining mechanically enforceable claims in scope into types, typed APIs, linter rules, or automated tests. Verify each new check fails on a real violation, then delete the replaced prose completely. Never leave duplicate prose beside the check.
3. **Guard operational policies**: Never delete an operational, runtime, or security rule based on a speculative sketch for code not yet inspected or edited. Keep operational, risk, and safety guardrails until real enforcing code exists and passes verification.
4. **Shrink root prompt files**: Shrink always-on root files such as `AGENTS.md` to concise survivors that checks cannot catch. Move task-specific instructions into on-demand skills or agent roles instead of crowding always-on root files.

## 3. Prune and verify

1. When evaluating whether surviving prose is needed, test whether subagents or workflows produce correct results without it.
2. For fan-out audits or evaluations across multiple instructions, orchestrate test runs using parallel subagents or workflows with isolated worktrees when the active harness supports them.
3. Delete any document, rule, or guideline that does not change agent behavior or whose absence does not cause test/task regressions. Never keep prose out of habit.

## 4. Report

Report byte sizes before and after, rules converted into structural code/tests, and docs pruned.
