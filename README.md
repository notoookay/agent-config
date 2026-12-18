# agent-config

> [!WARNING]
> **Deprecated.** This repository is archived and no longer maintained.

Configuration for visible, two-way Claude Code ⇄ Codex collaboration. Either agent can drive the other through a persistent tmux session while both exchange durable context through a per-project scratchpad (`.agents/scratchpad.md`). The user can watch the peer agent work without relaying prompts by hand.

The `content/` directory is not a mirror of any machine's config files: it carries the canonical collaboration content plus instructions for an agent to configure a machine itself. The `instructions/` directory holds wenyang's full global agent instructions (reply language, work pacing, git rules, comment and docstring conventions, and the collaboration protocol) as a reference copy of `~/.claude/CLAUDE.md` and `~/.codex/AGENTS.md`.

## Setup on a new machine

Clone the repo, then tell your agent (Claude Code or Codex) to do the rest:

```
gh repo clone notoookay/agent-config
```

> Follow the instructions in agent-config/SETUP.md to set up this machine.

The agent merges the content into `~/.claude/CLAUDE.md`, `~/.claude/commands/codex.md`, `~/.codex/AGENTS.md`, and `~/.codex/prompts/cc.md` without touching unrelated local config. Codex MCP registration is optional as a fallback when tmux is unavailable.

## How collaboration works

1. The controlling agent records the task, decisions, and questions in `.agents/scratchpad.md`.
2. It starts or resumes the peer's interactive CLI in a named tmux session rooted at the project.
3. It sends a short instruction with `tmux send-keys`; the peer reads the full context from the scratchpad.
4. It monitors the peer with `tmux capture-pane`, reviews the result, and continues in the same native agent session.

The direction is symmetric: Codex can drive Claude Code with `/prompts:cc`, and Claude Code can drive Codex with `/codex`. To watch without competing for keyboard input, attach read-only:

```sh
tmux attach -r -t <session-name>
```

Detach with `Ctrl-b`, then `d`. The controlling agent leaves the tmux session alive for later inspection and resumption.

## Layout

- [`SETUP.md`](SETUP.md) — step-by-step instructions addressed to the agent
- [`content/claude-collaboration.md`](content/claude-collaboration.md) — Claude's tmux controller and scratchpad protocol
- [`content/codex-command.md`](content/codex-command.md) — Claude's `/codex` collaboration command
- [`content/codex-agents.md`](content/codex-agents.md) — Codex's tmux controller and scratchpad protocol
- [`content/codex-cc-prompt.md`](content/codex-cc-prompt.md) — Codex's `/prompts:cc` collaboration prompt
- [`instructions/claude/CLAUDE.md`](instructions/claude/CLAUDE.md) — full global instructions for Claude Code (`~/.claude/CLAUDE.md`)
- [`instructions/codex/AGENTS.md`](instructions/codex/AGENTS.md) — full global instructions for Codex (`~/.codex/AGENTS.md`), minus machine-specific sections

## Updating

Edit the files under `content/`, push, then on other machines pull and re-run the SETUP.md instructions — they're idempotent.
