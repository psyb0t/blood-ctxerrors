---
title: Common error codes
description: Look up the ctxerrors common codes and the message each one prints.
---

The common codes are defined in [`ctxerrors.commerr.Code`](https://github.com/psyb0t/blood-ctxerrors/blob/main/ctxerrors/src/commerr/code.blood). They match the Go ctxerrors `commerr` sentinels, with the same messages. Create an error with a code using `ctxerrors.code(.NotFound, "user $id")`, map a driver error to one with `ctxerrors.from_as`, and test any error chain with `err.is(.NotFound)`.

A missing object and an unavailable backend are different conditions. Use `NotFound` for the former and `Unavailable` for the latter.

<!-- COMMON CODES -->
