#!/usr/bin/env bash
# PreToolUse(Bash): blocks commits that include an AI co-author trailer.

if ! command -v jq >/dev/null 2>&1; then
  echo "no-coauthor: jq is not installed; skipping the check." >&2
  exit 0
fi

input="$(cat)"
cmd="$(jq -r '.tool_input.command // ""' <<<"$input")"
[ -z "$cmd" ] && exit 0

grep -qE 'git[[:space:]].*commit' <<<"$cmd" || exit 0
grep -qiE 'co-authored-by:[[:space:]]*(claude|codex|copilot|cursor|openai|anthropic|gemini)' <<<"$cmd" || exit 0

jq -n '{hookSpecificOutput:{hookEventName:"PreToolUse",permissionDecision:"deny",permissionDecisionReason:"Remove the AI Co-Authored-By trailer from the commit before continuing."}}'
