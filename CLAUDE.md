# doc-to-report

Python app that accepts photos and/or PDFs, sends their content to an AI model to generate a report, and returns the result to the user as a PDF.

## Guidelines

Always follow these files when writing or changing code:

- @coding-style.md: Python style, naming, typing, and tooling rules
- @testing.md: how to write, run, and structure tests

## Pipeline

1. **Input**: receive one or more images (JPG, PNG) or PDFs
2. **Extraction**: convert the files into content the AI model can read (text, or images for vision)
3. **AI call**: send the content to the model with a report prompt
4. **Output**: render the model's response into a PDF and return it

Keep each stage in its own module so any of them can be swapped without touching the others (for example, changing the AI provider or the PDF library).

## Project structure

```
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
- Don't modify `CLAUDE.md`, `coding-style.md`, or `testing.md` unless asked