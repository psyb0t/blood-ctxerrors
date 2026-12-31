---
title: Report API
description: Use typed causes, adapter maps, source locations, and joined failures in Blood.
---

## Construct a report

| Function | Behavior |
| --- | --- |
| `ctxerrors.new<E>(operation, code)` | Create a classified failure without a cause. |
| `ctxerrors.from_cause(operation, cause, code)` | Preserve a cause with an optional common code. Omit the code to leave it unclassified. |
| `ctxerrors.translate(operation, cause, key, rules)` | Look up a typed key in a caller-supplied map and keep the original cause. A missing key leaves the report unclassified. |
| `ctxerrors.wrap(operation, report)` | Add an outer operation and keep the report as a child. |
| `ctxerrors.join(operation, reports)` | Preserve several child reports in order. An empty vector returns `.None`. |
| `report.with_site(site)` | Attach a caller-supplied file, line, and function to this frame. |

Use an adapter-level `Map<Key, ctxerrors.commerr.Code>` to translate stable backend error codes or response fields. Giving each adapter its own map lets two backends share one public error vocabulary.

Match `report.code() == .Some(.NotFound)` for a missing object. A report with child failures returns a code only when all children agree. A joined missing record and timeout therefore has no single common code.

## Inspect and display a report

Use `report.operation()` and `report.site()` to inspect the frame. Use `report.cause()` for this frame's typed cause and `report.children()` to inspect wrapped or grouped reports.

`report.public_message()` returns the message for the common code, or `operation failed` if no common code applies. It excludes the operation, source location, and cause. Use `report.diagnostic()` for internal logs. It includes the cause's `Show` output and can expose database or request details. Keep those diagnostics inside your trust boundary.

## Declare a typed failure

A Blood `fails` clause takes a non-generic error type. Put a `Report<E>` inside a domain error variant to keep the original cause type, or return it as the error in `Result<T, Report<E>>`. See [the adapter example](./getting-started.md#run-the-database-example).
