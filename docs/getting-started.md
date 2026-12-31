---
title: Get started
description: Install ctxerrors in a Blood project or run the SQLite example in Docker.
---

## Install in a Blood project

With Blood 0.0.28 installed, use the following command from your package or workspace:

```sh
blood pkg add github:psyb0t/blood-ctxerrors@v0.2.0 --path ctxerrors
```

The dependency exports `ctxerrors` and `ctxerrors.commerr`. It requires no capability grants. Update the dependency version and lockfile when upgrading.

## Run the database example

Clone the [repository](https://github.com/psyb0t/blood-ctxerrors) and run this command from the checkout on Linux x86-64 with Docker and Make:

```sh
make example
```

The [example program](https://github.com/psyb0t/blood-ctxerrors/blob/main/examples/database/main.blood) looks up users in an in-memory SQLite database. The repository layer maps `sql.Error` to common codes, the service layer adds its own message, and the handler picks a status by code and prints the whole chain:

```text
500 (build greeting: select user 1: Error.Usage)
200 hello ada
404 (build greeting: select user 2: not found)
400 (user id 0: invalid argument)
```

The first lookup runs before the table exists. `Usage` has no common code, so the driver's text stays in the message.

<!-- DATABASE EXAMPLE -->
