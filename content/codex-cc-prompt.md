---
description: Collaborate with Claude Code via the shared scratchpad — you plan, Claude implements
argument-hint: <task>
---

The user wants you to collaborate with Claude Code on this task, following the shared-scratchpad protocol from your global AGENTS.md ("Agent Collaboration: Shared Scratchpad with Claude Code").

Task: $ARGUMENTS

1. Read `.agents/scratchpad.md` in full if it exists — pick up prior context and answer any `@codex` questions in your entry. Create it if missing (and gitignore `.agents/` in git repos). Keep an `## agents` block at the top recording `- codex thread: <id>` and `- claude session: <id>`; it is updated in place while the rest of the file stays append-only.
2. Gather enough local context to scope the task, then append a `## [codex] <topic>` entry: your plan with ordered steps, key decisions and their reasoning, risks/edge cases, and any questions for `@claude`. Reference code by file path and line rather than pasting blocks.
3. Keep the plan concrete enough that Claude can implement it without asking you to re-derive context.
4. In chat, summarize what you added and tell the user the plan is ready — they can pick it up in Claude Code (e.g. `/codex` there, or just ask Claude to read the scratchpad and implement).
5. If you drive Claude Code yourself rather than handing off, reuse one session: `claude --session-id <uuid> -p …` the first time, `claude --resume <id> -p …` after that, with the id recorded in the `## agents` block.
