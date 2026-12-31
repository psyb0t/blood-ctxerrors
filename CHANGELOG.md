# Changelog

## Unreleased

- Update the documentation build's WebSocket dependencies to address denial-of-service advisories.

## [0.1.0] - 2026-12-31

- Wrap typed Blood failures with an operation and optional source location.
- Translate backend errors with adapter-owned maps and retain the original cause.
- Join multiple failures and provide separate public messages and internal diagnostics.
- Run the database example with a real in-memory SQLite lookup and DuckDB HTTP error fixtures.

[0.1.0]: https://github.com/psyb0t/blood-ctxerrors/releases/tag/v0.1.0
