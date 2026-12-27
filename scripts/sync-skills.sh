#!/usr/bin/env bash
# sync-skills.sh — Sync skills from dstack repository to ~/.pi/agent/skills
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="${SCRIPT_DIR}/../skills"
DEST_DIR="${HOME}/.pi/agent/skills"

echo "=== Syncing skills from dstack to ~/.pi/agent/skills ==="
echo "Source:      ${SRC_DIR}"
echo "Destination: ${DEST_DIR}"

if [[ ! -d "${SRC_DIR}" ]]; then
  echo "Error: Source directory ${SRC_DIR} not found." >&2
  exit 1
fi

mkdir -p "${DEST_DIR}"

COUNT=0
for skill_path in "${SRC_DIR}"/*; do
  if [[ -d "${skill_path}" ]]; then
    skill_name="$(basename "${skill_path}")"
    # Copy directory contents recursively
    mkdir -p "${DEST_DIR}/${skill_name}"
    cp -R "${skill_path}/"* "${DEST_DIR}/${skill_name}/"
    echo "  ✓ synced: ${skill_name}"
    COUNT=$((COUNT + 1))
  fi
done

echo "========================================================"
echo "Successfully synced ${COUNT} skills to ${DEST_DIR}"
