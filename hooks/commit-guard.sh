#!/usr/bin/env bash
# Runs before an agent's shell commands. On `git commit`:
#   1. blocks AI co-author trailers;
#   2. sets the owner as the author, if the clone uses another identity.
#
# Each agent has its own config:
#   Claude Code and Grok CLI: .claude/settings.json
#   Codex: .codex/hooks.json
#
# Off in Cursor (Grok desktop and cloud agents): its cloud agents always commit as
# "Cursor Agent", and that's fine. Don't apply this script by hand there.
#
# It searches the raw input, because each agent names the command field differently.
# Exit code 2 blocks the command in all of them.

owner_name="nopitown"
owner_email="39603392+nopitown@users.noreply.github.com"

# Cursor can also load .claude/settings.json, so removing its own config isn't enough.
[ -n "${CURSOR_VERSION:-}" ] && exit 0

input="$(cat)"

if grep -qE 'git[[:space:]].*commit' <<<"$input"; then
  if grep -qiE 'co-authored-by:[[:space:]]*(claude|codex|copilot|cursor|grok|openai|anthropic|gemini)' <<<"$input"; then
    echo "Remove the AI Co-Authored-By trailer from the commit before continuing." >&2
    exit 2
  fi

  repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
  if [ "$(git -C "$repo" config user.email)" != "$owner_email" ]; then
    git -C "$repo" config user.name "$owner_name" >&2
    git -C "$repo" config user.email "$owner_email" >&2
  fi
fi

exit 0
