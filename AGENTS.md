# blood-ctxerrors

Blood library that wraps errors with a message at every layer, maps driver errors to common codes, and joins several failures into one. The library is in `ctxerrors/`. The standalone consumer example and its tests are in `examples/database/`.

Use `make check lint test example` with Docker. Change the example and README alongside any public API change.
