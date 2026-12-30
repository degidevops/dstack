#!/usr/bin/env bash
# sync.sh — Central sync script for dstack artifacts to target harnesses
# Usage: ./scripts/sync.sh [--harness pi|claude|...]
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

HARNESS="pi"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --harness)
      HARNESS="$2"
      shift 2
      ;;
    *)
      echo "Unknown option: $1" >&2
      echo "Usage: $0 [--harness pi]" >&2
      exit 1
      ;;
  esac
done

echo "=== Syncing dstack artifacts (target harness: ${HARNESS}) ==="

if [[ "${HARNESS}" == "pi" ]]; then
  DEST_BASE="${PI_AGENT_DIR:-${HOME}/.pi/agent}"

  # 1. Sync skills (portable)
  SKILLS_SRC="${REPO_ROOT}/skills"
  SKILLS_DEST="${DEST_BASE}/skills"
  if [[ -d "${SKILLS_SRC}" ]]; then
    mkdir -p "${SKILLS_DEST}"
    skill_count=0
    for skill_path in "${SKILLS_SRC}"/*; do
      if [[ -d "${skill_path}" ]]; then
        skill_name="$(basename "${skill_path}")"
        mkdir -p "${SKILLS_DEST}/${skill_name}"
        cp -R "${skill_path}/"* "${SKILLS_DEST}/${skill_name}/"
        skill_count=$((skill_count + 1))
      fi
    done
    echo "  ✓ Synced ${skill_count} skills to ${SKILLS_DEST}"
  fi

  # 2. Sync agents (portable role specs)
  AGENTS_SRC="${REPO_ROOT}/agents"
  AGENTS_DEST="${DEST_BASE}/agents"
  if [[ -d "${AGENTS_SRC}" ]]; then
    mkdir -p "${AGENTS_DEST}"
    agent_count=0
    for agent_file in "${AGENTS_SRC}"/*.md; do
      if [[ -f "${agent_file}" ]]; then
        cp "${agent_file}" "${AGENTS_DEST}/"
        agent_count=$((agent_count + 1))
      fi
    done
    echo "  ✓ Synced ${agent_count} agent specs to ${AGENTS_DEST}"
  fi

  # 3. Sync Pi-specific extensions
  EXT_SRC="${REPO_ROOT}/harnesses/pi/extensions"
  EXT_DEST="${DEST_BASE}/extensions"
  if [[ -d "${EXT_SRC}" ]]; then
    mkdir -p "${EXT_DEST}"
    ext_count=0
    for ext_path in "${EXT_SRC}"/*; do
      if [[ -d "${ext_path}" ]]; then
        ext_name="$(basename "${ext_path}")"
        mkdir -p "${EXT_DEST}/${ext_name}"
        cp -R "${ext_path}/"* "${EXT_DEST}/${ext_name}/"
        ext_count=$((ext_count + 1))
      fi
    done
    echo "  ✓ Synced ${ext_count} extensions to ${EXT_DEST}"
  fi

  echo "========================================================"
  echo "Successfully completed sync for Pi harness."
else
  echo "Error: Harness '${HARNESS}' is not yet supported." >&2
  exit 1
fi
