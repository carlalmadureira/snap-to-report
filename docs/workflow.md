# Workflow

## Before coding
- Read the relevant files before changing anything
- For anything touching more than 2 files, write a short plan and wait for approval
- Ask if the requirements are unclear instead of guessing

## While coding
- Make small, focused changes, one concern at a time
- Write the test first for bug fixes, so it fails before the fix
- Formatting runs automatically through a hook, so don't format by hand

## Before finishing
- Run tests, lint, and type checks, and fix any failures
- Summarize what changed and why in a few lines

## Git
- Never commit directly to main
- Use Conventional Commits (`docs:`, `feat:`, `fix:`, `test:`)
- Don't commit or push unless asked

## When stuck
- After two failed attempts, stop and explain what you tried
- Never delete tests or loosen checks to make them pass