#!/usr/bin/env bash

branch=$(git branch --show-current 2>/dev/null)

echo "Project: doc-to-report"
echo "Current branch: ${branch:-unknown}"

if [[ "$branch" == "main" || "$branch" == "master" ]]; then
  echo "WARNING: you are on $branch. Create a feature branch before making changes."
fi

echo
echo "Recent commits:"
git log --oneline -5 2>/dev/null

echo
echo "Uncommitted changes:"
git status --short 2>/dev/null

echo
echo "Reminder: follow CLAUDE.md, coding-style.md and testing.md. Run tests, lint and type checks before finishing."
exit 0