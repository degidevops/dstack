---
name: no-comments
description: "Audit codebase comments, eliminate redundant comments and symptom workarounds, and encode true constraints into structural checks. Use when auditing codebase comments or removing redundant comments."
disable-model-invocation: true
---

# No comments

Audit comments in scope with fresh eyes. Eliminate redundant explanations and workaround rationalizations. Act on accepted findings.

## Scope

Use the caller's files or diff. Otherwise use the current diff against the base branch, default `main`, including the working tree.

## Steps

1. **Delegate review to an auditor subagent**:
   Spawn a read-only auditor with a dedicated role if the active harness supports subagents; otherwise audit the comments directly:
   - Identify redundant comments (explaining obvious code).
   - Identify comments explaining workarounds for bugs (violating `principle-fix-root-causes`).
   - Identify constraint comments (`do not remove`, `do not change wording`, etc.).
   The auditor reports file:line, comment text, classification (`MUST KILL` vs `CONSTRAINT`), and rationale.

2. **Inspect findings**:
   - Reject flags on intentional architectural patterns that are genuinely unencodable.
   - Reject flags that attempt to keep workaround comments instead of fixing root causes.
   - For ambiguous `do not remove` comments, trace the symbol's history (`git log -S`, or use the `why` skill). If a keep cannot be justified, delete the comment.

3. **Fix trivial accepted flags**:
   Delete redundant comments, dead code paths, or obsolete parameter docs directly.

4. **Fix root causes for workaround comments**:
   Implement the smallest root-cause fix in scope (`principle-fix-root-causes`, `principle-redesign-from-first-principles`). Remove the comment and the workaround. Never bolt on symptom guards.

5. **Encode constraints into structure**:
   For valid constraint comments, apply `principle-encode-lessons-in-structure`:
   - Replace comments with types, runtime assertions, linter rules, or test invariants.
   - Once encoded and verified, delete the comment. Never leave duplicate prose beside the check.

6. **Report**:
   Report total deletions, root-cause fixes applied, constraints encoded into tests/types, and any open items.
