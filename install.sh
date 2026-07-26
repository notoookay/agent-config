#!/usr/bin/env bash
# Symlink agent config files into place and register the Codex MCP server.
# Safe to re-run; existing real files are backed up as *.bak.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link() {
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    echo "backing up $dst -> $dst.bak"
    mv "$dst" "$dst.bak"
  fi
  ln -sfn "$src" "$dst"
  echo "linked $dst -> $src"
}

link "$REPO_DIR/claude/CLAUDE.md"          "$HOME/.claude/CLAUDE.md"
link "$REPO_DIR/claude/commands/codex.md"  "$HOME/.claude/commands/codex.md"
link "$REPO_DIR/codex/AGENTS.md"           "$HOME/.codex/AGENTS.md"

if command -v claude >/dev/null && command -v codex >/dev/null; then
  if ! claude mcp get codex >/dev/null 2>&1; then
    claude mcp add -s user codex -- codex mcp-server
    echo "registered codex MCP server (user scope)"
  else
    echo "codex MCP server already registered"
  fi
else
  echo "NOTE: install both 'claude' and 'codex' CLIs, then re-run to register the MCP server"
fi

echo "done"
