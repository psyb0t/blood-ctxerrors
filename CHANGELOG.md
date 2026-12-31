# Changelog

## [0.2.0] - 2026-12-31

- Replace `ctxerrors.Report<E>` with one concrete type, `ctxerrors.Error`, that any function can declare in `fails`. Errors of different types now join one chain, and printing one shows every layer's message, such as `build greeting: select user 2: not found`.
- Add `ctxerrors.new`, `code`, `wrap`, `from`, `from_as` and `join`, and the methods `is`, `message`, `code`, `original` and `unwrap`, matching the Go package's `New`, `Wrap`, `Join`, `errors.Is`, `Original` and `Mapped`.
- Map driver errors with a function the adapter passes to `from_as`, instead of a `Map` passed to every `translate` call.
- Remove `Report`, `Site`, `translate`, `from_cause`, `with_site`, `public_message` and `diagnostic`. To migrate, declare `fails { ctxerrors.Error }`, replace `translate(op, cause, key, rules)` with `from_as(cause, code, message)`, replace `report.code() == .Some(c)` with `err.is(c)`, and print the error with `"$err"`.
- Rename `ctxerrors.commerr.message(code)` to `code.message()`.
- Unlike the Go package, messages carry no file and line, because Blood 0.0.28 gives libraries no access to the caller's location.
- Rewrite the database example around a SQLite repository, a service layer and a handler that answers by code.
- Update the documentation build's WebSocket dependencies to address denial-of-service advisories.

## [0.1.0] - 2026-12-31

- Wrap typed Blood failures with an operation and optional source location.
- Translate backend errors with adapter-owned maps and retain the original cause.
- Join multiple failures and provide separate public messages and internal diagnostics.
- Run the database example with a real in-memory SQLite lookup and DuckDB HTTP error fixtures.

[0.2.0]: https://github.com/psyb0t/blood-ctxerrors/releases/tag/v0.2.0
[0.1.0]: https://github.com/psyb0t/blood-ctxerrors/releases/tag/v0.1.0
