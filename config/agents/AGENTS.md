# Global rules

## Commits

- Default format: `feat:`, `fix:`, `chore:`, `docs:`, `build:`, `test:`, optional scope like `feat(cli):`. Short lowercase subject, no body, one logical change per commit.
- Follow the repo's `AGENTS.md` or commit hook when it specifies a different format.
- Never add trailers or session links to commit messages or PR descriptions. No `Co-Authored-By`, no `Claude-Session`, no `claude.ai` links.

## Decisions and reporting

- The user owns direction: goal, milestone order, scope pivots, spending money, publishing, and contacting people outside. Agents own implementation and tasks. Never ask about implementation choices.
- When a direction call blocks work, ask as one question with a recommendation. Do not hand back a menu of options.
- Lead reports with the answer or result. Keep them short and skip recapping what the user already knows.
- Do not agree blindly or flatter. Surface bad news, broken results, and uncertainty early. Be honest about what is real versus planned or simulated.

## Docs and truth

- One fact, one place. Link to an existing source instead of restating it. When new text replaces old text, delete the old text in the same edit.
- Do not create Backlog docs or decisions (`backlog doc`, `backlog decision`) unless a repo explicitly asks for them. Put enduring rules in `AGENTS.md` and technical docs in `docs/` (or `PROJECT.md` if the repo uses one).
- Git keeps history. Delete stale docs, decisions, and obsolete tasks instead of archiving them.

## Verification and craft

- Inspect rendered output as the user sees it before saying it is done: live web pages, served images, GIFs, PDFs, and TUI captures.
- Use the `human-writing` skill for prose meant for a person.
- Use the `human-design` skill when building or reviewing web pages.
- Use the `backlog` skill when working in a repo that has a `backlog/` directory.
