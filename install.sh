#!/usr/bin/env bash
# Install clip-image: symlinks the CLI tool and Claude Code skill.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="${HOME}/.local/bin"
CLAUDE_CMD_DIR="${HOME}/.claude/commands"

mkdir -p "$BIN_DIR" "$CLAUDE_CMD_DIR"

# Symlink the CLI tool
ln -sf "${SCRIPT_DIR}/bin/clip-image" "${BIN_DIR}/clip-image"
chmod +x "${SCRIPT_DIR}/bin/clip-image"
echo "Linked: ${BIN_DIR}/clip-image"

# Symlink the Claude Code skill
ln -sf "${SCRIPT_DIR}/commands/paste-image.md" "${CLAUDE_CMD_DIR}/paste-image.md"
echo "Linked: ${CLAUDE_CMD_DIR}/paste-image.md"

# Check PATH
if ! echo "$PATH" | tr ':' '\n' | grep -qx "$BIN_DIR"; then
    echo ""
    echo "Warning: ${BIN_DIR} is not in your PATH."
    echo "Add to your shell profile:  export PATH=\"\${HOME}/.local/bin:\${PATH}\""
fi

echo ""
echo "Done. Use '/paste-image' in Claude Code to grab clipboard images."
