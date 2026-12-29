---
name: recall
description: "Reconstruct recent working context from pi session history, live git state, and the shared record (commits, PRs, issues), then hand back a tight current-state brief. Use for 'recall my work on X', 'catch me up', 'what have I been working on', 'where did I leave off', before starting or resuming work."
disable-model-invocation: false
---

# Recall

**Before you start or resume work, rebuild the user's recent working context and hand back a tight capsule of where things stand now and what to do next.**

Keep it tight and on-topic. Read only what the in-scope threads need, then stop.

Your context lives in two records:
1. **Your session history**: Holds what was done, decided, and attempted in prior `pi` sessions.
2. **The shared record**: Holds source control history (`git log`, `git status`, branches, PRs), issue tracker, and test logs. A feature with a bug tail keeps most of its story here.

Session transcripts for `pi` live at:
`~/.pi/agent/sessions/--<workspace-slug>--/*.jsonl`

1. **Classify, then route**:
   - Resuming a single active thread or reviewing current uncommitted work is a direct git inspection (`git status`, `git diff`), not this.
   - `recall` loads working context across recent sessions before you act. If the user already provided a full state capsule (paths, branch, exact change), use it and skip mining.

2. **Lock the scope before searching**:
   - Pin the time window (default: last 7 days), the topic if named, and the active workspace directory.
   - State the scope back to the user. Never silently expand or shrink the scope.

3. **Fan out across session history**:
   - When multiple candidate sessions exist, spawn parallel read-only auditor subagents using `swarm_delegate`:
     ```typescript
     swarm_delegate({
       tasks: [
         {
           task: "Search session transcripts for topic '<topic>' in ~/.pi/agent/sessions/...",
           role: "You inspect past pi sessions. Report goal, key decisions, failed attempts, and artifacts. Read-only.",
           tools: ["read", "grep", "find", "ls", "bash"]
         }
       ]
     })
     ```
   - For one or two sessions, skip the fan-out and inspect directly. The main thread receives only concise findings.

4. **Sweep the shared record**:
   - Check git history for recent commits, active branches, stashes, and commit messages related to the topic (`git log -n 10 --oneline`, `git status`).
   - When the topic names a specific subsystem or bug, check associated test files and issue tickets.

5. **Verify against live state**:
   - Take the branches, diffs, and files surfaced by mining and verify them against the actual working tree (`git status`, `git diff --stat`).

6. **Write the brief**:
   - Group by thread. Stay strictly on the named topic. Apply the **unslop** writing style.

## Output Contract

Lead with the capsule, then thread status, then problems, then the next move:

- **Capsule**: At most 5 bullets. What this work is and where it stands overall.
- **Threads**: One line each, prefixed with exactly one status tag:
  - `[merged #N]`
  - `[open PR #N]`
  - `[in flight <branch>]`
  - `[verified, uncommitted]`
  - `[reverted #N]`
  - `[planned, not started]`
- **Problems**: At most 5 recurring issues. Include symptoms users reported and any fix that was attempted and reverted.
- **Next move**: The single most useful, concrete next action.

Cite past session references or git commit SHAs. Never invent unverified history.
