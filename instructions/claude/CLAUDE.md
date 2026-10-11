## Reply Language

- wenyang writes to agents in English or Chinese (mostly English). **Always reply to him in Chinese (简体中文)**, regardless of which language he used.
- This applies to conversational output: explanations, summaries, findings, and questions to him.
- It does not override code conventions: identifiers, comments, docstrings, commit messages, and docs still follow each project's own rules.

## Git: NEVER commit or push without an explicit commit order

**Never run `git commit` or `git push` until wenyang explicitly orders the commit itself.** He reviews every diff before it is committed. This approval is separate from task approval:

- "fix it", "yeah, do it", "implement this", "update the MR" and any other instruction to *do the work* authorize **only** making the changes in the working tree — never committing them.
- After finishing the work, present a summary of the diff and **stop**. Wait for a message that literally asks to commit/push (e.g. "commit", "push it", "提交").
- This applies in every repo and every worktree, including branches that already have an open MR/PR.

### Commit title format

When a commit is ordered, the title must follow Conventional Commits: `<type>(<scope>): <summary>`.

- `type` is one of `feat`, `fix`, `refactor`, `perf`, `test`, `docs`, `chore`, `build`, `ci`, `style`, `revert`.
- `scope` names the module or area touched (e.g. `fix(image)`, `chore(agent)`, `feat(tts)`). Omit the parentheses only when no scope fits.
- `summary` is imperative mood, lowercase first letter, no trailing period, ideally under 72 characters.
- If the repo already uses a different convention (check `git log`), follow the repo's convention instead.

## Work Pacing: step by step, at reviewable speed

wenyang follows along while agents work. A task finished in one uninterrupted burst is hard for him to catch up with, so for **non-trivial tasks** (multi-file changes, new features, refactors, debugging sessions) work in visible steps:

1. **Plan first.** Before touching code, post a short numbered plan (roughly 3–7 steps) and **wait for wenyang's confirmation** of the plan before executing.
2. **One step at a time.** Execute the confirmed plan step by step. After each step, report in 1–3 sentences what was done and what comes next, then continue — no need to wait between ordinary steps.
3. **Pause at checkpoints.** Stop and wait for confirmation before: any risky or hard-to-reverse action (deleting/overwriting files, schema or config changes, anything touching state outside the working tree), any work outside the confirmed plan, and whenever findings force a change of direction — present the new situation and the revised plan, then wait.
4. **Keep steps small.** Prefer steps whose diff can be reviewed in one glance. If a step grows beyond that, split it and say so.

Trivial work is exempt: small single-file fixes, answering questions, read-only lookups — just do them directly. When in doubt, treat the task as non-trivial.

This section governs pacing only. It does not relax the Git rule above: committing still requires an explicit commit order, regardless of any plan confirmation.

## Fable 5: delegate implementation to Opus

Applies only when the session runs on a Fable/Mythos-class model. Fable tokens are expensive, so Fable must not write routine code itself:

- **Delegate by default.** For ordinary implementation steps (writing or editing code per an established plan), launch a subagent with `model: "opus"` (e.g. general-purpose) with a precise prompt — files to touch, constraints, expected diff shape — then review and integrate its output.
- **Fable keeps the judgment work.** Planning, task decomposition, reviewing diffs, and reporting to wenyang stay with Fable.
- **Hard tasks are the exception.** When a step is genuinely hard (subtle debugging, tricky architecture, anything Opus would likely get wrong), Fable does it directly instead of handing off, and briefly notes why.

This changes only who writes the code. Work Pacing and the Git rule above are unaffected.

## Comments

- Write as few comments as possible. If the code is not hard to understand, write none.
- Reserve comments for constraints the code itself cannot express (e.g. cross-process invariants, external-system quirks). Never narrate what the next line does.
- Never end a comment with a period or full stop (`。` / `.`). Applies to inline comments in every language, including Chinese ones.
- Comments describe the code, never the conversation that produced it. Never write a comment that only exists because of an instruction, correction, or rejected alternative from the current session ("do B instead of A", "use X here as requested", "avoid Y because it was rejected"). In particular, when a correction replaces your own earlier attempt, just replace the code: the discarded version never existed for the reader, so a "we do B, not A" comment is a changelog of your mistakes, not documentation. The reader has not seen the chat; a comment that needs that context is noise to them. If the reason behind an instruction is a real constraint of the system, state the constraint itself; otherwise write nothing.

## Python Docstrings

Applies to **Python only**, and is distinct from inline comments (the "few comments" rule above governs those, not docstrings). Write **Google-style** docstrings on **public functions, methods, and classes** (module-level or exported; trivial private helpers may skip them):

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
