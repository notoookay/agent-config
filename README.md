# agent-config

Configuration for the Claude Code ⇄ Codex two-agent setup: Codex (GPT) plans, Claude Code implements, and they communicate through a per-project scratchpad (`.agents/scratchpad.md`) so nothing needs to be relayed by hand.

This repo does **not** mirror any machine's config files. It carries the canonical content plus instructions for an agent to configure a machine itself.

## Setup on a new machine

Clone the repo, then tell your agent (Claude Code or Codex) to do the rest:

```
gh repo clone notoookay/agent-config
```

> Follow the instructions in agent-config/SETUP.md to set up this machine.

The agent merges the content into `~/.claude/CLAUDE.md`, `~/.claude/commands/codex.md`, `~/.codex/AGENTS.md`, and `~/.codex/prompts/cc.md`, and registers the `codex` MCP server — without touching unrelated local config.

## Layout

- [`SETUP.md`](SETUP.md) — step-by-step instructions addressed to the agent
- [`content/claude-collaboration.md`](content/claude-collaboration.md) — collaboration protocol section for Claude's global `CLAUDE.md`
- [`content/codex-command.md`](content/codex-command.md) — the `/codex` slash command
- [`content/codex-agents.md`](content/codex-agents.md) — Codex's side of the protocol, for its global `AGENTS.md`
- [`content/codex-cc-prompt.md`](content/codex-cc-prompt.md) — Codex's `/prompts:cc` custom prompt (mirror of `/codex`)

## Updating

Edit the files under `content/`, push, then on other machines pull and re-run the SETUP.md instructions — they're idempotent.
