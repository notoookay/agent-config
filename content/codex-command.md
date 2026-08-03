---
description: Collaborate with Codex in a visible tmux session using the shared scratchpad
---

The user wants you to collaborate with Codex (GPT) on this task, following the shared-scratchpad protocol from your global CLAUDE.md ("Codex Collaboration").

Task: $ARGUMENTS

1. Read the entire scratchpad if it exists. Gather enough local context, then append a `## [claude]` entry containing the task, relevant paths, constraints, and questions for `@codex`.
2. Following the tmux protocol in your global CLAUDE.md, start or resume the recorded Codex tmux and native thread. Record both in the `## agents` block.
3. Send Codex a short prompt to read the scratchpad and respond there. Tell the user the tmux session name and the read-only watch command.
4. Monitor until Codex finishes or needs input. Read its scratchpad entry and captured output, critique it against the codebase, and append amendments or follow-up questions.
5. Continue in the same Codex session until the requested planning, implementation, or review outcome is complete. Summarize the result to the user and record completion status in the scratchpad.

Use Codex MCP only if tmux is unavailable and MCP is configured. In that case, reuse one `threadId` with `codex-reply` for the whole task.
