---
title: Common error codes
description: Look up ctxerrors classifications and the messages returned to callers.
---

The common codes are defined in [`ctxerrors.commerr.Code`](https://github.com/psyb0t/blood-ctxerrors/blob/main/ctxerrors/src/commerr/code.blood). They mirror the Go ctxerrors `commerr` vocabulary. Each application picks the mapping from these codes to its own transport.

A missing object and an unavailable backend are different conditions. Use `NotFound` for the former and `Unavailable` for the latter. An unclassified report returns `operation failed`.

<!-- COMMON CODES -->
