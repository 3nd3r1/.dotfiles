---
name: backlog
description: Work with Backlog.md boards and run lean PM triage passes. Use in any repo with a backlog/ directory when picking up, creating, splitting, updating, or closing tasks, triaging drafts, or when asked to act like a PM, prioritize the backlog, audit milestones, or clean up stale tasks and docs.
---

# Backlog workflow

Manage project work through the `backlog` CLI so board state stays accurate and lean.

## CLI rules

- Use `nix-shell` when a repo provides `tools/bin/backlog` through its shell.
- Never edit markdown files under `backlog/` directly. Always use the `backlog` CLI so frontmatter, IDs, and links stay valid.
- Prefer `--plain` when reading tasks for context and `--json` when parsing programmatically.
- Read the built-in guides on first use in a session: `backlog instructions overview`, and before lifecycle actions: `task-creation`, `task-execution`, `task-finalization`.

## Working a task

- Work only on the current milestone and build only what it needs.
- Set status to `In Progress` and assignee to the harness doing the work (`@claude`, `@agy`, `@codex`, or `@opencode`). These are labels, not routing.
- Record out-of-scope ideas or unrelated bugs with `backlog draft create "<title>" -d "<what and why>"` and carry on. Never widen the current task.
- When blocked by a contradiction or direction call, leave a comment stating exactly what is needed (`backlog task edit <ID> --comment "..." --comment-author <assignee>`), set status to `Blocked` if the board has it, and stop.
- Before marking `Done`, verify every acceptance criterion, tick it off, write a short final summary, and commit the `backlog/` changes alongside the code.

## Tasks only, no docs or decisions

- Do not create `backlog doc` or `backlog decision` records unless a repo explicitly asks for them. Agents read `AGENTS.md` automatically on turn 1, not `backlog/decisions/`.
- Enduring rules belong in `AGENTS.md`. Technical specs belong in `docs/`. Product and business truth belongs in `PROJECT.md` if the repo uses one.
- Delete obsolete tasks and docs instead of letting `backlog/archive/` pile up. Git history is the archive. If the CLI requires archiving before deleting, run both steps.

## Lean PM triage pass

Use this checklist when asked to review, prioritize, or clean up a backlog:

1. Read `AGENTS.md`, `backlog milestone list --plain`, `backlog task list --plain`, and `backlog draft list --plain`.
2. Check open tasks against the real codebase. Close tasks that are already implemented, fix drifted paths or commands, and delete tasks that no longer make sense.
3. Audit milestones and ordering:
   - Assign orphan tasks to a milestone or cut them.
   - Fix milestone inversions where a task belongs earlier or depends on something in a later milestone.
   - Set priority and `ordinal` so blockers and user-facing bugs sit ahead of polish.
4. Triage drafts: promote to the right milestone, merge into an existing task, or delete.
5. Tighten weak tasks. Each workable task needs a clear why, concrete files or areas, and binary acceptance criteria a command or test can check. Split oversized tasks.
6. Check for doc bloat. Flag or trim duplicated rules between `AGENTS.md`, `README.md`, and `docs/`.
7. Apply the non-controversial updates directly via the CLI. Do not ask about routine cleanup. Bring only real direction calls (milestone order, scope cuts, pivots) to the user as one question with a recommendation.
