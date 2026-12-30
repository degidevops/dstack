---
name: create-verification
description: Generate a project-local skill that drives an app the way a user does and captures proof - web, CLI, API, bot or library, on any platform including Termux. Use for "make a verify skill", "how do we prove this works", or when a project has no scripted way to show behaviour.
disable-model-invocation: true
---

# Create verification

Produce `<project-root>/.pi/skills/verify-<app>/` (or `<project-root>/.agents/skills/verify-<app>/`), written for an agent reading it cold, mid-task. Always write to the project-local skills directory, NEVER to the global/user skills directory (`~/.pi/agent/skills/` or `~/.agents/skills/`). Create the directory if it does not exist.

## Safety first
Verification must never send real orders, spend money, message real people or change live data. Use paper, sandbox or local modes, and confirm by observation (endpoint, account ID, network) that the mode is real. Do not trust the flag name. If safety cannot be confirmed, stop and say so. Keep secrets out of evidence.

## 1. Interview the repo, not the user
Ask only what cannot be observed.
- Surface: what does a user touch?
- Run: documented start command, ports, env vars, seed data, auth
- Drive: existing tests or harness first, then CLI, HTTP, tmux or browser automation. Before relying on a tool, run a minimal command with it on this platform. If it fails, pick another; if none works, report that part as unverified.
- Observe: logs, responses, exit codes, DB rows, screenshots
- Isolate: can two runs coexist? If not, say so.
- Understand unfamiliar areas with the how skill if present.

If the app does not build or start, fix or report that first.

## 2. Write the skill
Frontmatter (`name: verify-<app>`, description with when to use it), then, with real commands and no placeholders:
- **Launch**: command, ready signal (usable, not just alive)
- **Doctor**: one read-only check, including that the safe mode is active
- **Drive**: the real user path, stable selectors
- **Evidence**: action plus resulting state and side effects; where it is saved
- **Cleanup**: stop only what this run started; keep evidence
- **Helpers**: any shipped script, executable, with invocation shown

## 3. Feature map
`features/README.md` as index, plus one file per user-facing feature (start with 3-5). Each has: Sub-features, How to get to it, Driving it (preconditions, exact command, expected result), Gotchas. Include failure journeys (rejected input, timeout, restart). Never weaken a journey to make it pass.

## 4. Prove it
Run it once end to end: launch, doctor, drive one feature, capture, clean up, check the evidence survived. Then break that feature on a scratch change and confirm the run fails; revert. Fix what fails.

## 5. Hand off
Report what was proven, what was not run, and any stand-in (mock, paper account) that differs from production.
