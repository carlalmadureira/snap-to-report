#!/usr/bin/env bash
# PreToolUse (Edit|Write): block edits to protected files.
# Exit code 2 blocks the tool call, and the message on stderr is shown to Claude.

file=$(jq -r '.tool_input.file_path // empty')
[ -z "$file" ] && exit 0

base=$(basename "$file")

block() {
  echo "Blocked: $1 is protected. Ask the user before changing it." >&2
  exit 2
}

# .env and .env.local are blocked, but .env.example is allowed
if [[ "$base" == ".env" || ( "$base" == .env.* && "$base" != ".env.example" ) ]]; then
  block "$base"
fi

case "$file" in
  */.git/*)  block ".git/" ;;
  */uv.lock) block "uv.lock" ;;
esac

exit 0