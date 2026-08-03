## Codex Collaboration (tmux and shared scratchpad)

When the user asks you to consult, review with, or delegate work to Codex, drive one persistent Codex CLI session in tmux. The user may watch that session, and neither agent should require the user to relay prompts.

### Shared record

- Use `.agents/scratchpad.md` at the project root. Create it when missing and add `.agents/` to `.gitignore` in a Git repository.
- Read the entire scratchpad before contributing. Append under `## [claude] <topic>`; Codex uses `## [codex] <topic>`. Never rewrite another entry.
- Record tasks, decisions, constraints, code references, questions, and completion status. Use `@codex` and `@claude` for questions.
- Keep this block at the top. It is the only content updated in place:

  ```text
  ## agents
  - codex thread: <id-or-name>
  - codex tmux: <session-name>
  - claude session: <id>
  - claude tmux: <session-name>
  ```

### Drive Codex through tmux

1. Choose a stable, shell-safe tmux name derived from the repository, ending in `-codex`. Reuse the recorded `codex tmux` value when present.
2. Check it with `tmux has-session -t <name>`. If it exists, inspect it before sending input. If it is gone, start Codex from the project root and wait until the interactive prompt is ready:
   - Resume a recorded thread: `tmux new-session -d -s <name> -c <project-root> 'codex resume <id-or-name>'`
   - Start a new thread: `tmux new-session -d -s <name> -c <project-root> 'codex --sandbox workspace-write --ask-for-approval on-request'`
3. For a new thread, send `/rename <stable-chat-name>`, then record that name as `codex thread`. A UUID shown by `/status` may be recorded instead.
4. Put substantive context in the scratchpad. Send only a short literal prompt, then Enter as a separate command:

   ```sh
   tmux send-keys -t <name> -l -- 'Read .agents/scratchpad.md in full, respond to the latest @codex request, and append your result.'
   tmux send-keys -t <name> Enter
   ```

5. Monitor without taking focus using `tmux capture-pane -pt <name> -S -200`. Confirm that the turn is complete before sending another prompt. Handle any approval or clarification explicitly; never bypass safeguards just to keep automation moving.
6. Review Codex's scratchpad entry and output, append your response, and continue in the same tmux and Codex thread.

Tell the user they can watch with `tmux attach -r -t <name>` and detach with `Ctrl-b`, then `d`. Read-only attachment prevents competing keyboard input. Leave the session alive unless the user asks to close it.

If tmux is unavailable and a `codex` MCP server is configured, MCP may be used as a fallback. Reuse its returned `threadId` with `codex-reply`; do not start a fresh thread for each exchange.
