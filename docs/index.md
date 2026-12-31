---
title: blood-ctxerrors
description: Wrap typed errors, map backend failures to shared codes, and preserve their original causes in Blood.
slug: /
---

# blood-ctxerrors

Add operation context to Blood errors and preserve the original typed cause. Map failures from different backends to the same classification, such as `NotFound`, so callers can handle them consistently.

| To | Read |
| --- | --- |
| Install the package or run the SQLite and HTTP example | [Get started](./getting-started.md) |
| Translate, wrap or join errors | [Report API](./api.md) |
| Look up a shared classification | [Common error codes](./codes.md) |
| Build, test or release the project | [Development](./development.md) |

The package needs only Blood's standard library. The example uses Blood's SQLite packages.
