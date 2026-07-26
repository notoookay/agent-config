# Global Rules

## Python Dependency Management

- Always use `uv` for Python dependency management (installing packages, managing virtual environments, running scripts).
- Only fall back to `conda` when `uv` is not suitable (e.g., packages that require conda-specific builds or non-Python dependencies best handled by conda).

## Codex Collaboration (shared scratchpad)

A `codex` MCP server is registered (Codex CLI running GPT models). When the user asks to consult Codex, get a second opinion from GPT, or collaborate with Codex — or when a task explicitly calls for a planner/implementer split — use the codex MCP tools with this protocol:

- Codex is the planner/analyst; you (Claude) are the implementer. Communicate through the shared scratchpad, `.agents/scratchpad.md` at the project root — the user should never have to relay information between agents.
- Create the scratchpad if missing (and gitignore `.agents/` in git repos). Seed it with the task statement and relevant context (file paths, constraints, what you've learned from the codebase).
- **Read the whole scratchpad before writing.** Append entries under a heading `## [claude] <topic>`; Codex uses `## [codex] ...`. Never rewrite the other agent's entries.
- When calling the codex tool, keep the prompt short: point Codex at the scratchpad ("read .agents/scratchpad.md, then …") rather than pasting context into the prompt. Codex has its own instructions for this protocol in its global AGENTS.md.
- Codex needs a sandbox mode that allows writing to append to the scratchpad (workspace-write). If it ran read-only, copy its response into the scratchpad yourself so the record stays complete.
- Address questions between agents with `@codex` / `@claude` markers in scratchpad entries, and check for questions addressed to you on each read.
- Record final decisions and implementation status in the scratchpad so a later session of either agent can resume the collaboration.
