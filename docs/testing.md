# Testing Guidelines

Follow these conventions when writing or changing tests in this project.

## Tools

- **pytest** as the test runner
- **pytest-cov** for coverage
- **pytest-mock** (or `unittest.mock`) for mocking
- Configure everything in `pyproject.toml`

## Commands

```bash
# Run all tests
uv run pytest

# Run one file or one test
uv run pytest tests/test_extraction.py
uv run pytest tests/test_extraction.py::test_extracts_text_from_pdf

# Run with coverage
uv run pytest --cov=src/doc_to_report --cov-report=term-missing
```

## Structure

- Mirror the source layout: `src/doc_to_report/extraction/` is tested in `tests/extraction/`
- Name files `test_<module>.py` and functions `test_<behavior>()`
- Use descriptive names that state the expected behavior: `test_rejects_file_larger_than_limit`
- Keep sample files (small PDFs and images) in `tests/fixtures/`
- Share fixtures through `conftest.py`

## What to test

- **Input**: valid files, wrong file types, empty files, oversized files, corrupted files
- **Extraction**: text PDFs, scanned PDFs, multi-page PDFs, different image formats
- **AI layer**: prompt construction, response parsing, and error handling
- **Output**: the generated PDF exists, opens, and contains the expected sections
- **Edge cases**: no content extracted, very long documents, non-English text

## Mocking rules

- **Never call the real AI API in tests**: it is slow, costs money, and gives non-deterministic results
- Mock the AI client at the boundary and return fixed responses
- Test failure paths by mocking timeouts, rate limits, and malformed responses
- Don't mock your own pure functions; test them directly
- Use real fixture files for extraction and PDF rendering tests

## Writing good tests

- Follow Arrange, Act, Assert, with a blank line between each part
- Test one behavior per test
- Keep tests independent: no shared state, no required execution order
- Use `@pytest.mark.parametrize` for the same logic with different inputs
- Use `tmp_path` for any file the test writes
- Assert on specific values, not just that "something" was returned
- Use `pytest.raises` to check expected exceptions, and match on the message

## Example

```python
import pytest

from doc_to_report.input.validation import validate_file, FileTooLargeError


@pytest.mark.parametrize("size_mb", [11, 50, 100])
def test_rejects_file_larger_than_limit(tmp_path, size_mb):
    large_file = tmp_path / "big.pdf"
    large_file.write_bytes(b"0" * size_mb * 1024 * 1024)

    with pytest.raises(FileTooLargeError, match="10 MB"):
        validate_file(large_file)
```

## Before finishing any task

- All tests pass
- New code has tests, including at least one failure case
- Bug fixes include a test that failed before the fix
- Coverage did not go down
- Lint, format, and type checks still pass