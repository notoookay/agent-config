---
description: Collaborate with Codex (GPT) via the shared scratchpad — Codex plans, Claude implements
---

The user wants you to collaborate with Codex (GPT) on this task, following the shared-scratchpad protocol from your global CLAUDE.md ("Codex Collaboration").

Task: $ARGUMENTS

1. Gather enough local context to scope the task, then create/update `.agents/scratchpad.md` with a `## [claude]` entry: the task, relevant file paths, constraints, and any specific questions for `@codex`.
2. Call the `codex` MCP tool with a short prompt telling it to read `.agents/scratchpad.md` and append its plan (use workspace-write sandbox so it can write). Use the session-continuation tool (e.g. `codex-reply`) for follow-ups instead of starting a fresh session.
3. Read what Codex wrote, critique it against your knowledge of the codebase, and record your amendments in the scratchpad.
4. Summarize the agreed plan to the user, implement it, and log completion status in the scratchpad. Confirm with the user before large or destructive changes.
