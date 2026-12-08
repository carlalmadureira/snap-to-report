#!/usr/bin/env bash
# PostToolUse (Edit|Write): format Python files with Ruff after Claude edits them.

file=$(jq -r '.tool_input.file_path // empty')

[[ "$file" == *.py ]] || exit 0
[ -f "$file" ] || exit 0

uv run ruff format "$file" >/dev/null 2>&1
exit 0