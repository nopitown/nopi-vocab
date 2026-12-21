#!/usr/bin/env bash
# Runs before an agent's shell commands. Blocks commits with an AI co-author trailer,
# unless the author is Cursor Agent: its cloud agents set their own author and co-authors.
#
# Each agent has its own config:
#   Claude Code and Grok CLI: .claude/settings.json
#   Codex: .codex/hooks.json
#
# It searches the raw input, because each agent names the command field differently.
# Exit code 2 blocks the command in all of them.

input="$(cat)"

grep -qE 'git[[:space:]].*commit' <<<"$input" || exit 0
grep -qiE 'co-authored-by:[[:space:]]*(claude|codex|copilot|cursor|grok|openai|anthropic|gemini)' <<<"$input" || exit 0

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
git -C "$repo" var GIT_AUTHOR_IDENT 2>/dev/null | grep -qi 'cursoragent@cursor\.com' && exit 0

echo "Remove the AI Co-Authored-By trailer from the commit before continuing." >&2
exit 2
