# blood-ctxerrors

[![CI](https://github.com/psyb0t/blood-ctxerrors/actions/workflows/pipeline.yml/badge.svg?branch=main)](https://github.com/psyb0t/blood-ctxerrors/actions/workflows/pipeline.yml)
[![Version](https://raw.githubusercontent.com/psyb0t/blood-ctxerrors/badges/version.svg)](https://github.com/psyb0t/blood-ctxerrors/releases)
[![License](https://raw.githubusercontent.com/psyb0t/blood-ctxerrors/badges/license.svg)](LICENSE)

Wrap Blood errors with a message at every layer they pass through, map driver errors to common codes such as `NotFound`, and match those codes anywhere in the chain. This is the Blood port of [ctxerrors for Go](https://github.com/psyb0t/ctxerrors).

Without it, a failure reaches `main` as `blood failure: sql.Error`. With it, the same failure reads `build greeting: select user 2: not found`.

[Documentation](https://psyb0t.github.io/blood-ctxerrors/) · [Agent index](https://psyb0t.github.io/blood-ctxerrors/llms.txt) · [Full Markdown docs](https://psyb0t.github.io/blood-ctxerrors/llms-full.txt) · [Buy me a coffee](https://buymeacoffee.com/psyb0t)

## Contents

- [Install](#install)
- [Run the example](#run-the-example)
- [Working with errors](#working-with-errors)
- [Development](#development)
- [Agent skill](#agent-skill)
- [License](#license)

## Install

In a Blood project using Blood 0.0.28:

```sh
blood pkg add github:psyb0t/blood-ctxerrors@v0.2.0 --path ctxerrors
```

## Run the example

From a checkout on Linux x86-64 with Docker and Make:

```sh
make example
```

The example looks up users in Blood's in-memory SQLite database. The repository layer maps `sql.Error` to common codes, the service layer adds its own message, and the handler answers 404 for any error that matches `NotFound`. See [the full example](https://psyb0t.github.io/blood-ctxerrors/getting-started/#run-the-database-example).

## Working with errors

Declare `fails { ctxerrors.Error }` and wrap at each layer:

```blood
fn find_user(id: i64) -> str needs { sql.Db } fails { ctxerrors.Error } {
    let user = sql.query_one<User>("SELECT name FROM users WHERE id = ?", [sql.int(id)]) catch {
        e => fail ctxerrors.from_as(e, sql_code(e), "select user $id"),
    }
    move user.name
}

fn greeting(id: i64) -> str needs { sql.Db } fails { ctxerrors.Error } {
    let name = find_user(id) catch {
        e => fail ctxerrors.wrap(move e, "build greeting"),
    }
    "hello $name"
}
```

`ctxerrors.from` wraps any error that implements `Show`, `ctxerrors.wrap` adds a layer to a ctxerrors error, and `ctxerrors.join` combines several. `err.is(.NotFound)` checks every layer. `sql_code` is the adapter's own map from `sql.Error` to a common code. Blood gives libraries no access to the caller's file and line yet, so unlike the Go package there is no `[file:line]` stamp. See the [error API](https://psyb0t.github.io/blood-ctxerrors/api/) and [common codes](https://psyb0t.github.io/blood-ctxerrors/codes/).

## Development

```sh
make check lint test sec example docs-build
```

The development image pins Blood 0.0.28. The library itself depends only on Blood's standard library. See the [development guide](https://psyb0t.github.io/blood-ctxerrors/development/) or run `make help`.

## Agent skill

Use the [blood-ctxerrors skill](.agents/skills/blood-ctxerrors/SKILL.md) when adding context to errors, mapping driver errors to common codes, or joining failures in Blood.

## License

[MIT](LICENSE).
