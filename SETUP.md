# Setup Instructions (for the agent)

You are an AI coding agent configuring this machine for visible, two-way Claude Code ⇄ Codex collaboration. Either agent can drive the other's interactive CLI through tmux, and they communicate durable context through a per-project scratchpad (`.agents/scratchpad.md`) instead of through the user.

Perform these steps. Every step must be **idempotent and non-destructive**: merge into existing files, never overwrite unrelated content, and skip anything already in place.

## 1. Check prerequisites

Verify all three commands are installed: `claude --version`, `codex --version`, and `tmux -V`. If one is missing, tell the user how to install it and stop — don't attempt installation without their consent. Authentication for both agent CLIs must also be completed by the user once per machine.

## 2. Claude global instructions

Merge the contents of [`content/claude-collaboration.md`](content/claude-collaboration.md) into `~/.claude/CLAUDE.md`:

- If the file doesn't exist, create it with this content.
- If it exists but has no `## Codex Collaboration` section, append the content as-is.
- If the section already exists but differs, replace just that section with the repo version (the repo is the source of truth for this section only — leave every other section untouched).

## 3. Claude `/codex` slash command

Copy [`content/codex-command.md`](content/codex-command.md) to `~/.claude/commands/codex.md` (create the directory if needed). Overwriting is fine here — this whole file belongs to this setup.

## 4. Codex global instructions

Merge the contents of [`content/codex-agents.md`](content/codex-agents.md) into `~/.codex/AGENTS.md`, using the same merge rules as step 2 (the marker section here is `# Agent Collaboration: Shared Scratchpad with Claude Code`).

## 5. Codex `/cc` custom prompt

Copy [`content/codex-cc-prompt.md`](content/codex-cc-prompt.md) to `~/.codex/prompts/cc.md` (create the directory if needed). Overwriting is fine here — this whole file belongs to this setup. In Codex CLI it's invoked as `/prompts:cc <task>`.

## 6. Optionally register Codex as an MCP server for Claude Code

The normal transport is tmux. Ask whether the user also wants an MCP fallback. Only when they agree, check with `claude mcp get codex`; if it is not registered, run:

```sh
claude mcp add -s user codex -- codex mcp-server
```

Then verify it connects with `claude mcp list`. Do not alter other MCP registrations.

## 7. Report

Tell the user what was created, merged, or skipped. If MCP was registered, remind them to restart running Claude Code sessions. Show the read-only watch command: `tmux attach -r -t <session-name>`.
