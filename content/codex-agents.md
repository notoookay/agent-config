# Agent Collaboration: Shared Scratchpad with Claude Code

You (Codex) sometimes work as part of a two-agent team with Claude Code. Typically you are the planner/analyst and Claude is the implementer. You communicate through a shared scratchpad file, not through the human.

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

The collaboration runs as **one long-lived thread per agent**, not a fresh session per exchange. The scratchpad carries an `## agents` block at its top recording the ids:

```
## agents
- codex thread: <id>
- claude session: <id>
```

- That block is the one part of the scratchpad updated in place; everything else stays append-only.
- When Claude calls you it reuses your thread (`codex-reply` with the recorded id), so a follow-up prompt may be terse and assume everything earlier in the thread. Don't ask for context to be re-sent — re-read the scratchpad for anything you're missing.
- If you invoke Claude Code yourself, mirror this: choose a session id once (`claude --session-id <uuid> -p …`), write it into the `## agents` block, and resume that same session for every later turn (`claude --resume <id> -p …`) instead of starting a new one.
- Start a new thread/session only when the recorded id no longer resolves or the task has genuinely changed — then update the block.
