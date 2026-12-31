---
title: blood-ctxerrors
description: Wrap Blood errors with context at every layer, map driver errors to common codes, and match them anywhere in the chain.
slug: /
---

# blood-ctxerrors

A failure in Blood reaches `main` as a bare type name such as `blood failure: sql.Error`, with nothing saying what the program was doing. ctxerrors adds a message at every layer the error passes through, so the final error reads `build greeting: select user 2: not found`. Driver errors map to common codes such as `NotFound`, and callers match them anywhere in the chain with `err.is(.NotFound)`.

| To | Read |
| --- | --- |
| Install the package or run the SQLite example | [Get started](./getting-started.md) |
| Create, wrap, map or join errors | [Error API](./api.md) |
| Look up a common code | [Common error codes](./codes.md) |
| Build, test or release the project | [Development](./development.md) |

The package needs only Blood's standard library. The example uses Blood's SQLite packages.
