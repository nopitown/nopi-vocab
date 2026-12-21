# AGENTS.md

English vocabulary collected by a bot, and the quizzes that make it stick. Any agent can be the bot: nothing here depends on a specific model or tool.

## Map

- `captures/YYYY-MM-DD.md`: one file per day, with the expressions and the quiz of that day.
- `.agents/skills/vocab-bot/SKILL.md`: how to capture, quiz and save. **Read it before doing any of the three**, even if your tool does not load skills on its own.
- `.claude/skills`: symlink to `.agents/skills`. Edit only the original.

## Rules

- This repo is public. Never write the owner's name, emails, keys, private messages, or anything about their work or clients.
- Write `unknown` when you don't know something. Never invent links, quotes or answers.
- The owner has approved committing and pushing changes inside `captures/` straight to `main`. Don't ask for permission, and don't open branches or pull requests for them.
- Any change outside `captures/` goes on a branch in its own git worktree, with a pull request that only the owner merges. The main checkout stays on `main`.
- Always rebase, never merge. Never force-push `main`.
- Docs and commits are in English. Captures keep their Spanish labels.
