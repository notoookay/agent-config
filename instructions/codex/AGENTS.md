# Reply Language

The user (wenyang) writes in English or Chinese (mostly English). **Always reply to him in Chinese (简体中文)**, regardless of which language he used. This applies to conversational output — explanations, summaries, findings, questions to him. It does not override code conventions: identifiers, comments, docstrings, commit messages, and docs still follow each project's own rules. Inter-agent communication (e.g. the shared scratchpad below) stays in English.

# Work Pacing: step by step, at reviewable speed

wenyang follows along while agents work. A task finished in one uninterrupted burst is hard for him to catch up with, so for **non-trivial tasks** (multi-file changes, new features, refactors, debugging sessions) work in visible steps:

1. **Plan first.** Before touching code, post a short numbered plan (roughly 3–7 steps) and **wait for wenyang's confirmation** of the plan before executing.
2. **One step at a time.** Execute the confirmed plan step by step. After each step, report in 1–3 sentences what was done and what comes next, then continue — no need to wait between ordinary steps.
3. **Pause at checkpoints.** Stop and wait for confirmation before: any risky or hard-to-reverse action (deleting/overwriting files, schema or config changes, anything touching state outside the working tree), any work outside the confirmed plan, and whenever findings force a change of direction — present the new situation and the revised plan, then wait.
4. **Keep steps small.** Prefer steps whose diff can be reviewed in one glance. If a step grows beyond that, split it and say so.

Trivial work is exempt: small single-file fixes, answering questions, read-only lookups — just do them directly. When in doubt, treat the task as non-trivial. Never run `git commit` or `git push` unless wenyang explicitly orders the commit itself — plan confirmation is not commit approval.

# Git: Commit Title Format

When a commit is ordered, the title must follow Conventional Commits: `<type>(<scope>): <summary>`.

- `type` is one of `feat`, `fix`, `refactor`, `perf`, `test`, `docs`, `chore`, `build`, `ci`, `style`, `revert`.
- `scope` names the module or area touched (e.g. `fix(image)`, `chore(agent)`, `feat(tts)`). Omit the parentheses only when no scope fits.
- `summary` is imperative mood, lowercase first letter, no trailing period, ideally under 72 characters.
- If the repo already uses a different convention (check `git log`), follow the repo's convention instead.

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

# Technical Documentation

- Do not add document-header metadata such as status, update date, intended reader, source absolute path, or validation baseline unless wenyang explicitly requests it or the repository's required template includes it.
- Put technically relevant compatibility or version constraints in the section where they affect the implementation, rather than presenting them as generic document metadata.

# Comments and Docstrings

- Write as few code comments as possible. Reserve comments for durable behavior, constraints, or external-system quirks that the code cannot express clearly.
- Never end a comment with a period or full stop (`。` / `.`).
- Comments and docstrings must not contain planning phases, architectural deliberation, migration history, rejected alternatives, review discussion, or other decision-process history. Put that context in design documents, ADRs, or the collaboration scratchpad instead.
- Comments describe the code, never the conversation that produced it. Never write a comment that only exists because of an instruction, correction, or rejected alternative from the current session ("do B instead of A", "use X here as requested", "avoid Y because it was rejected"). In particular, when a correction replaces your own earlier attempt, just replace the code: the discarded version never existed for the reader, so a "we do B, not A" comment is a changelog of your mistakes, not documentation. The reader has not seen the chat; a comment that needs that context is noise to them. If the reason behind an instruction is a real constraint of the system, state the constraint itself; otherwise write nothing.
- Docstrings describe the current public contract and behavior, not why an approach was chosen over another.

# Python Docstrings

Applies to **Python only**, and is distinct from inline comments (a repo's "few comments" rule governs those, not docstrings). Write **Google-style** docstrings on **public functions, methods, and classes** (module-level or exported; trivial private helpers may skip them):

- Open with a **concise one-line summary** in the imperative mood. English summaries end with a period; **Chinese docstring text never ends with `。` or `.`** — not the summary line, not the `Args:`/`Returns:`/`Note:` descriptions, not a trailing paragraph. Full-width punctuation inside a sentence is fine; only the trailing stop is dropped.
- **Default to the one-line summary alone** — go straight to `Args:`. Add an extended description paragraph between the summary and `Args:` only when the behavior genuinely needs it (non-trivial algorithm, important context the summary can't hold); keep it short. Don't pad simple functions with prose.
- Document each parameter under `Args:` as `name: description` (omit `self`/`cls`). Don't repeat the type — it's already in the signature.
- Document the return under `Returns:` as `name: description` — include a name for the returned value, not its type.
- Document raised exceptions under `Raises:` as `ExceptionType: condition that triggers it`. Never use `Note:` for exceptions.
- Add a `Note:` section only for constraints or gotchas the signature can't express (side effects, offline/no-op behavior, ordering requirements).
- Only add docstrings to code you write or edit; don't retrofit existing modules unless asked.

```python
def sync_shooting_plan(plan_id: str, force: bool = False) -> SyncResult:
    """Sync a shooting plan to the connected device.

    Args:
        plan_id: Identifier of the plan to push.
        force: Overwrite an existing on-device plan instead of skipping.

    Returns:
        result: Outcome whose `.ok` reports whether the device accepted the plan.

    Note:
        No-op when the device is offline; callers must check `SyncResult.ok`.
    """
```
