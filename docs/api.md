---
title: Error API
description: Create, wrap, map and join errors with ctxerrors in Blood.
---

## One error type

`ctxerrors.Error` is a single concrete type. Declare `fails { ctxerrors.Error }` on every function that adds context. Errors from different libraries join the same chain because a foreign error is stored as its `Show` text.

## Create and wrap

| Function | Go equivalent | Behavior |
| --- | --- | --- |
| `ctxerrors.new(message)` | `ctxerrors.New` | A new error with no cause. |
| `ctxerrors.code(code, message)` | `ctxerrors.Wrap(commerr.ErrX, message)` | A new error that matches a common code. |
| `ctxerrors.wrap(err, message)` | `ctxerrors.Wrap` | Adds a layer to a `ctxerrors.Error`. Codes below it still match. |
| `ctxerrors.from(err, message)` | `ctxerrors.Wrap` on a foreign error | Wraps any error type that implements `Show`. |
| `ctxerrors.from_as(err, code, message)` | `Wrap` with the error map | Wraps a foreign error and tags the layer with a common code. |
| `ctxerrors.join(errs)` | `ctxerrors.Join` | Combines errors into one. An empty vector returns `.None`. |

Wrap at the point of failure with a postfix `catch`. A last `e =>` arm can read the error only when one error type is left, so a call that fails with several types gets an arm for each type but the last one:

```blood
fn load_config(path: str) -> str needs { std.sys.Fs } fails { ctxerrors.Error } {
    std.sys.Fs.read_text(path) catch {
        std.Malformed { at } => fail ctxerrors.from(std.Malformed { at }, "read config $path"),
        e => fail ctxerrors.from(e, "read config $path"),
    }
}

fn start() -> str needs { std.sys.Fs } fails { ctxerrors.Error } {
    load_config("app.toml") catch {
        e => fail ctxerrors.wrap(move e, "start server"),
    }
}
```

A missing file then prints `start server: read config app.toml: app.toml: No such file or directory`.

## Map driver errors to common codes

The Go package keeps one global map from driver errors to business errors. Blood errors are typed enums, so the map is a function the adapter writes once and passes to `from_as`:

```blood
fn sql_code(e: sql.Error) -> Option<ctxerrors.commerr.Code> {
    match e {
        .NotFound => .Some(.NotFound),
        .UniqueViolation => .Some(.AlreadyExists),
        _ => .None,
    }
}

let user = sql.query_one<User>(query, params) catch {
    e => fail ctxerrors.from_as(e, sql_code(e), "select user $id"),
}
```

When a code applies, the printed error shows the code's message instead of the driver's text, so driver details stay out of logs. `err.original()` still returns the driver's text. A `.None` code keeps the driver's text in the message.

## Inspect an error

| Method | Go equivalent | Returns |
| --- | --- | --- |
| `err.is(code)` | `errors.Is(err, commerr.ErrX)` | Whether this error or any error it wraps or joins carries `code`. |
| `"$err"` | `err.Error()` | Every layer's message, outermost first: `outer: inner: cause`. Joined errors print as `2 errors: a; b`. |
| `err.message()` | | This layer's message only. |
| `err.code()` | `CTXError.Mapped()` | The code set on this layer, if any. |
| `err.original()` | `CTXError.Original()` | The foreign error's text passed to `from` or `from_as`, or `""`. |
| `err.unwrap()` | `errors.Unwrap` | The wrapped errors: one after `wrap`, several after `join`. |

## Differences from Go

- **No file and line.** Go's ctxerrors appends `[file:line in function]` to each layer. Blood 0.0.28 gives code outside its standard library no way to read the caller's location, so each layer's message is what tells you where the error passed.
- **No nil errors.** Blood has no nil error, so there is no nil-wrap logging.
- **Foreign errors become text.** `from` stores the error's `Show` text. To branch on a foreign error's type, match it in the `catch` arm before wrapping, or map it to a code with `from_as`.
