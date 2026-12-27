# AGENTS.md — dstack Repository Guidelines

Guidelines for AI coding agents operating in, modifying, or extending the `dstack` repository.

## 1. Repository Identity & Mission

`dstack` is a unified engineering stack combining:
- **Agentic Skills & Principles (`skills/`)**: Operational playbooks, investigation methods, and reasoning rules.
- **Tools & Applications (`apps/`)**: Custom extensions, test harnesses, and swarm engines built to support smart, rigorous AI agents.

The core mission is eliminating hallucinated progress, sloppy reasoning, and unverified autonomy. Everything in this repository must maintain high signal-to-noise ratio, zero fluff, and executable precision.

## 2. Language & Content Conventions

- **User Communication**: Bahasa Indonesia (as specified in global instructions).
- **Code & Repository Artifacts**: English only (files, skill instructions, tool code, docs, comments, commit messages).
- **Style & Prose**: Strictly follow `skills/unslop/SKILL.md` — direct, active, unpadded technical writing. No hollow jargon, cheerleading, or marketing language.
- **Agent Instructions Hygiene**: Follow `skills/no-prose/SKILL.md` and `skills/no-comments/SKILL.md`. Prefer enforceable structure and code over narrative repetition.

## 3. Repository Layout & Contribution Guidelines

### 3.1 Tools & Applications (`apps/`)
- Tools in `apps/` are linked as **git submodules** (e.g., `apps/pi-swarm-suite`, `apps/mcness`).
- When adding a new tool:
  1. Add it as a git submodule: `git submodule add <repo-url> apps/<app-name>`.
  2. Document its purpose, integration points, and capabilities in `README.md`.
  3. Wire its commands/tools into `skills/dstack-mode/SKILL.md` if it provides new orchestration capabilities.
- When working within an app in `apps/`, adhere to that app's specific testing and development workflow. Ensure submodule pointers in `dstack` are updated intentionally.

### 3.2 Skills & Principles (`skills/`)
- Every skill resides in `skills/<skill-name>/SKILL.md` with clean YAML frontmatter:
  ```yaml
  ---
  name: <skill-name>
  description: "Concise description stating what it does and when/how to use it."
  ---
  ```
- Use `disable-model-invocation: true` for principles or internal sub-skills meant to be invoked via orchestrators (`dstack-mode`) rather than directly as user tools.
- Principles (`skills/principle-*`) must be concrete: include bad vs. good patterns, rationale, and actionable verification steps.
- Native Integration: Subagent workflows must use `pi-swarm-suite` tools (`swarm_agent`, `swarm_delegate`, `swarm_team`, `swarm_workflow`). Writers must be isolated with `worktree: true` or scoped to non-overlapping paths.
- Skill Synchronization: Run `./scripts/sync-skills.sh` after adding or editing skills to deploy them to `~/.pi/agent/skills/`.

## 4. Verification Gate (Definition of Done)

Before concluding any work or reporting completion in `dstack`:
1. **Prove It Works (`principle-prove-it-works`)**:
   - Inspect actual modified files and git diffs (`git diff`, `git status`).
   - If submodules were updated, confirm `.gitmodules` and git tree pointers are clean.
   - If executable code or scripts were touched, verify execution against real output.
2. **Catalog Integrity**:
   - Update `README.md` (repository structure and descriptions) and `skills/dstack-mode/SKILL.md` when adding, moving, or removing tools or skills.
3. **No Unstaged or Stray Files**:
   - Clean up temporary files, test scripts, or scratchpads before completing.
