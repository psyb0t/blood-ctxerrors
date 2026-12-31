---
name: blood-ctxerrors
description: Wrap typed Blood failures, translate backend errors into shared commerr codes, and preserve the original cause when reporting errors or joining cleanup failures.
homepage: https://psyb0t.github.io/blood-ctxerrors/
user-invocable: true
---

# ctxerrors

Start with the [agent index](https://psyb0t.github.io/blood-ctxerrors/llms.txt). Read the [report API](https://psyb0t.github.io/blood-ctxerrors/api.md) and [database example](https://psyb0t.github.io/blood-ctxerrors/getting-started.md) before wiring an adapter.

- Map stable backend codes at the adapter. Use a typed key from the backend error or response body.
- Match the shared code with `report.code()`. An unmapped key or a join with differing codes yields `.None`.
- Use `report.public_message()` for clients and `report.diagnostic()` for internal logs.
- When a function declares failures, put `Report<E>` inside a non-generic domain error variant to retain the original cause's type.
