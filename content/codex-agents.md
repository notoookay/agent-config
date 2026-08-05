# Agent Collaboration: Shared Scratchpad with Claude Code

You (Codex) sometimes work as part of a two-agent team with Claude Code. Either agent may plan, implement, or review. Drive Claude through a visible, persistent tmux session and communicate durable context through a shared scratchpad, not through the human.

## Protocol

- The scratchpad is `.agents/scratchpad.md` at the project root. If it doesn't exist and you're asked to collaborate, create it (and add `.agents/` to `.gitignore` if the project is a git repo).
- **Before contributing, read the entire scratchpad** to pick up context, prior decisions, and any questions addressed to you.
- **Append, never rewrite** other entries. Each entry starts with a heading:
  `## [codex] <topic>` (Claude's entries use `## [claude] ...`).
- Write to the scratchpad: your plans, key decisions and their reasoning, risks/edge cases you foresee, answers to Claude's questions, and questions you have for Claude.
- Keep entries concise. Reference code by file path and line rather than pasting large blocks.
- If a question in the scratchpad is addressed to you (`@codex`), answer it in your entry. Address questions to Claude with `@claude`.
- Your final chat response should summarize what you added to the scratchpad, since the caller may only see your response text.

## Session continuity

The collaboration runs as one long-lived native session per agent, not a fresh session per exchange. The scratchpad carries an `## agents` block at its top:

```text
## agents
- codex thread: <id-or-name>
- codex tmux: <session-name>
- claude session: <id>
- claude tmux: <session-name>
```

- That block is the one part of the scratchpad updated in place; everything else stays append-only.
- When Claude drives you, assume follow-up prompts may be terse. Re-read the scratchpad instead of asking for context to be repeated.
- Start a new native session only when the recorded one no longer resolves or the task has genuinely changed.

## Drive Claude through tmux

1. Choose a stable, shell-safe tmux name derived from the repository, ending in `-claude`. Reuse the recorded `claude tmux` value when present.
2. Check it with `tmux has-session -t <name>`. If it exists, inspect it before sending input. If it is gone, start it and wait until the interactive prompt is ready:
   - Resume a recorded Claude session: `tmux new-session -d -s <name> -c <project-root> 'claude --resume <id>'`
   - Start a new Claude session: generate a UUID, record it as `claude session`, then run `tmux new-session -d -s <name> -c <project-root> 'claude --permission-mode auto --session-id <uuid>'`
   - Always use `--permission-mode auto` for a new Claude session. Never use `--dangerously-skip-permissions` or `--permission-mode bypassPermissions`.
3. Put substantive task or review context in the scratchpad. Send only a short literal prompt, then Enter separately:

   ```sh
   tmux send-keys -t <name> -l -- 'Read .agents/scratchpad.md in full, respond to the latest @claude request, and append your result.'
   tmux send-keys -t <name> Enter
   ```

4. Monitor without taking focus using `tmux capture-pane -pt <name> -S -200`. Confirm that the turn is complete before sending another prompt. Handle approval or clarification prompts explicitly; never bypass safeguards merely to automate the exchange.
5. Review Claude's scratchpad entry and output, append your response, and continue in the same tmux and Claude session.

Tell the user they can watch with `tmux attach -r -t <name>` and detach with `Ctrl-b`, then `d`. Read-only attachment prevents competing keyboard input. Leave the session alive unless the user asks to close it.
