# doc-to-report

Python app that accepts photos and/or PDFs, sends their content to an AI model to generate a report, and returns the result to the user as a PDF.

## Guidelines

Always follow these files when writing or changing code:

- @docs/coding-style.md: Python style, naming, typing, and tooling rules
- @docs/testing.md: how to write, run, and structure tests
- @docs/workflow.md: how to plan, make changes, and finish a task

## Reference

Read these only when the task needs them:

- `docs/architecture.md`: pipeline stages and module responsibilities
- `docs/prompts.md`: how the report prompts are designed
- `docs/decisions/`: short notes on key technical choices

## Pipeline

1. **Input**: receive one or more images (JPG, PNG) or PDFs
2. **Extraction**: convert the files into content the AI model can read (text, or images for vision)
3. **AI call**: send the content to the model with a report prompt
4. **Output**: render the model's response into a PDF and return it

Keep each stage in its own module so any of them can be swapped without touching the others (for example, changing the AI provider or the PDF library).

## Project structure

```
CLAUDE.md
docs/             # guidelines and reference docs
.claude/          # hooks and Claude Code settings
src/doc_to_report/
    input/        # file validation and loading
    extraction/   # PDF and image processing
    ai/           # model client and prompts
    output/       # PDF rendering
tests/            # mirrors src/ layout
```

## Commands

```bash
uv sync                      # install dependencies
uv run pytest                # run tests
uv run ruff check .          # lint
uv run ruff format .         # format
uv run mypy .                # type check
```

## Hooks

Hooks in `.claude/` enforce some rules automatically:

- Python files are formatted with Ruff after every edit, so don't format them by hand
- Edits to `.env`, `.git/`, and `uv.lock` are blocked. Ask the user if one of them needs to change

## Project rules

- Never hardcode API keys. Read them from environment variables and document new ones in `.env.example`
- Never commit `.env` or any uploaded user files
- Validate file type and size before processing any upload
- Keep prompts in dedicated files or constants, not scattered inside functions
- Wrap every AI call with error handling for timeouts, rate limits, and malformed responses

## Workflow

- Make small, focused changes and explain what you changed
- Before finishing a task, run tests, lint, format, and type checks, and fix anything that fails
- Ask before adding a new dependency
- Ask before changing the project structure
- Don't modify `CLAUDE.md` or anything in `docs/` unless asked