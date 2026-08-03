---
description: Collaborate with Claude Code in a visible tmux session using the shared scratchpad
argument-hint: <task>
---

The user wants you to collaborate with Claude Code on this task, following the shared-scratchpad protocol from your global AGENTS.md ("Agent Collaboration: Shared Scratchpad with Claude Code").

Task: $ARGUMENTS

1. Read `.agents/scratchpad.md` in full if it exists. Create it if missing and add `.agents/` to `.gitignore` in a Git repository. Maintain the `## agents` block defined in your global AGENTS.md.
2. Gather enough local context, then append a `## [codex] <topic>` entry with the task, an actionable plan or review request, relevant paths and constraints, risks, and questions for `@claude`.
3. Following the tmux protocol in your global AGENTS.md, start or resume the recorded Claude tmux and native session. Record both values in the agents block.
4. Send Claude a short prompt to read the scratchpad and respond there. Tell the user the tmux session name and read-only watch command.
5. Monitor until Claude finishes or needs input. Review its code and scratchpad entry yourself; run appropriate checks, append findings, and send follow-ups through the same tmux session.
6. Stop after the requested outcome is complete or user review is required. Summarize the result and record completion status in the scratchpad. Leave the tmux session alive unless the user asks to close it.
