# Coding Style Guidelines

Follow these conventions for all Python code in this project.

## Formatting and layout

- Follow PEP 8 as the baseline
- Use 4 spaces for indentation, never tabs
- Keep lines to 88 characters (Black's default)
- Use an auto-formatter (**Black** or **Ruff format**) instead of formatting by hand
- Group imports: standard library, third-party, then local, each separated by a blank line
- Avoid wildcard imports (`from x import *`)

## Naming

- `snake_case` for functions, variables, and modules
- `PascalCase` for classes
- `UPPER_SNAKE_CASE` for constants
- Prefix with `_` for internal/private names
- Use descriptive names (`user_count`, not `uc`)

## Code quality

- Add **type hints** to function signatures and check them with `mypy` or `pyright`
- Write docstrings for public modules, classes, and functions (Google style)
- Keep functions short and focused on one task
- Prefer f-strings over `%` or `.format()`
- Use list/dict comprehensions when they stay readable
- Use `pathlib` instead of `os.path`
- Use context managers (`with`) for files and resources
- Prefer `is None` over `== None`

## Error handling

- Catch specific exceptions, never a bare `except:`
- Don't use mutable default arguments (`def f(x=[])`)
- Fail early with clear error messages

## Tooling

- **Ruff** for linting
- **Black** or Ruff for formatting
- **mypy** or **pyright** for type checking
- Configure everything in `pyproject.toml`

## Project hygiene

- Use virtual environments (`venv`, `uv`, or `poetry`)
- Pin dependencies
- Write tests with `pytest`
- Keep secrets out of code (use environment variables)