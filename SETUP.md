# Setup Instructions (for the agent)

You are an AI coding agent configuring this machine for Claude Code ⇄ Codex collaboration: Codex (GPT) acts as planner, Claude Code as implementer, and they communicate through a per-project scratchpad file (`.agents/scratchpad.md`) instead of through the user.

Perform these steps. Every step must be **idempotent and non-destructive**: merge into existing files, never overwrite unrelated content, and skip anything already in place.

## 1. Check prerequisites

Verify both CLIs are installed: `claude --version` and `codex --version`. If one is missing, tell the user how to install it and stop — don't attempt installation without their consent. (Note: `codex login` is also needed once per machine, which only the user can do.)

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

## 6. Register Codex as an MCP server for Claude Code

Check with `claude mcp get codex`; if not registered, run:

```sh
claude mcp add -s user codex -- codex mcp-server
```

Then verify it connects with `claude mcp list`.

## 7. Report

Tell the user what was created, merged, or skipped, and remind them to restart any running Claude Code session to pick up the MCP server.
