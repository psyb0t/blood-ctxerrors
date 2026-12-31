# blood-ctxerrors

[![CI](https://github.com/psyb0t/blood-ctxerrors/actions/workflows/pipeline.yml/badge.svg?branch=main)](https://github.com/psyb0t/blood-ctxerrors/actions/workflows/pipeline.yml)
[![Version](https://raw.githubusercontent.com/psyb0t/blood-ctxerrors/badges/version.svg)](https://github.com/psyb0t/blood-ctxerrors/releases)
[![License](https://raw.githubusercontent.com/psyb0t/blood-ctxerrors/badges/license.svg)](LICENSE)

Add operation context to typed Blood errors, translate backend errors to shared `commerr` codes, and keep the original cause. This is the Blood port of [ctxerrors for Go](https://github.com/psyb0t/ctxerrors).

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
blood pkg add github:psyb0t/blood-ctxerrors@v0.1.0 --path ctxerrors
```

## Run the example

From a checkout on Linux x86-64 with Docker and Make:

```sh
make example
```

The example runs a query against Blood's in-memory SQLite adapter and uses simulated DuckDB HTTP responses. Both translate a missing record to `ctxerrors.commerr.Code.NotFound`. A missing table and a wrong HTTP route stay unclassified. See [the full example](https://psyb0t.github.io/blood-ctxerrors/getting-started/#run-the-database-example).

## Working with errors

Pass an adapter-owned map to `ctxerrors.translate`, then use `report.code()` to match the common classification. Reports keep the original typed cause even when a mapping applies. Use `wrap` to add an operation or `join` to retain more than one failure. See the [report API](https://psyb0t.github.io/blood-ctxerrors/api/) and [common codes](https://psyb0t.github.io/blood-ctxerrors/codes/).

## Development

```sh
make check lint test sec example docs-build
```

The development image pins Blood 0.0.28. The library itself depends only on Blood's standard library. See the [development guide](https://psyb0t.github.io/blood-ctxerrors/development/) or run `make help`.

## Agent skill

Use the [blood-ctxerrors skill](.agents/skills/blood-ctxerrors/SKILL.md) when mapping errors across adapters or reporting chained failures in Blood.

## License

[MIT](LICENSE).
