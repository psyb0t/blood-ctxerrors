---
title: Get started
description: Install ctxerrors in a Blood project or run the database adapter example in Docker.
---

## Install in a Blood project

With Blood 0.0.28 installed, use the following command from your package or workspace:

```sh
blood pkg add github:psyb0t/blood-ctxerrors@v0.1.0 --path ctxerrors
```

The dependency exports `ctxerrors` and `ctxerrors.commerr`. It requires no capability grants. Update the dependency version and lockfile when upgrading.

## Run the database example

Clone the [repository](https://github.com/psyb0t/blood-ctxerrors) and run this command from the checkout on Linux x86-64 with Docker and Make:

```sh
make example
```

The [example program](https://github.com/psyb0t/blood-ctxerrors/blob/main/examples/database/main.blood) queries a real in-memory SQLite database and translates simulated error responses from a DuckDB HTTP adapter. Each backend uses a map keyed by its own error codes. The caller handles both missing-record cases with one `NotFound` check.

```text
SQLite: record not found
DuckDB HTTP: record not found
Wrong route: operation failed
Timeout: timeout
```

The remote adapter example uses typed response fixtures and makes no network requests.

<!-- DATABASE EXAMPLE -->
