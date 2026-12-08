#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="mentor-study-scaffold"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_SRC="$(cd "${SCRIPT_DIR}/.." && pwd)"

# Global skill discovery directories across mainstream AI coding agents:
# - ~/.gemini/config/skills : Google Antigravity (IDE / App / agy CLI)
# - ~/.gemini/skills        : Gemini CLI
# - ~/.agents/skills        : Open Agent Skills standard (skills CLI, OpenCode, Gemini alias)
# - ~/.codex/skills         : OpenAI Codex CLI / App
# - ~/.cursor/skills        : Cursor IDE Agent
# - ~/.claude/skills        : Anthropic Claude Code
TARGET_ROOTS=(
  "${HOME}/.gemini/config/skills"
  "${HOME}/.gemini/skills"
  "${HOME}/.agents/skills"
  "${HOME}/.codex/skills"
  "${HOME}/.cursor/skills"
  "${HOME}/.claude/skills"
)

echo "Source skill directory: ${SKILL_SRC}"
echo "Linking '${SKILL_NAME}' across global AI agent skill directories..."

for root in "${TARGET_ROOTS[@]}"; do
  mkdir -p "${root}"
  dest="${root}/${SKILL_NAME}"
  if [[ -d "${dest}" && ! -L "${dest}" ]]; then
    echo "  [SKIP] ${dest} exists as a real directory (not overwriting)."
    continue
  fi
  ln -sfn "${SKILL_SRC}" "${dest}"
  echo "  [OK]   ${dest} -> $(readlink "${dest}")"
done

echo "Done! '${SKILL_NAME}' is ready across Antigravity, Gemini CLI, Codex, Cursor, and Claude Code."
