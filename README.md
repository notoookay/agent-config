# agent-config

Shared configuration for the Claude Code ⇄ Codex two-agent setup, synced across machines.

## What's here

| File | Symlinked to | Purpose |
|------|--------------|---------|
| `claude/CLAUDE.md` | `~/.claude/CLAUDE.md` | Global rules for Claude Code, including the Codex collaboration protocol |
| `claude/commands/codex.md` | `~/.claude/commands/codex.md` | `/codex` slash command: Codex plans, Claude implements |
| `codex/AGENTS.md` | `~/.codex/AGENTS.md` | Codex's side of the shared-scratchpad protocol |

The two agents collaborate through `.agents/scratchpad.md` in each project (gitignored), so no manual copy-paste between them is needed. Codex is exposed to Claude Code as an MCP server (`codex mcp-server`).

## Setup on a new machine

```sh
git clone git@github.com:notoookay/agent-config.git ~/github/agent-config
~/github/agent-config/install.sh
```

The script symlinks the files into place (backing up any existing ones as `*.bak`) and registers the `codex` MCP server with Claude Code at user scope.

## Editing

Edit the files here (or through their symlinks), then commit and push. On other machines, `git pull` picks up the changes immediately — no re-install needed.
