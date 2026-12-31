---
title: Development
description: Build and verify the Blood package and its documentation before releasing a tag.
---

The [Blood package](https://github.com/psyb0t/blood-ctxerrors/tree/main/ctxerrors) contains the error report API and the common classifications. The [example directory](https://github.com/psyb0t/blood-ctxerrors/tree/main/examples/database) exercises the API from a separate workspace package.

Run the same checks as CI:

```sh
make check lint test sec example docs-build
```

The library tests run on the Blood interpreter and natively. The native suite also tests an in-memory SQLite lookup and verifies that a missing table stays distinct from a missing row.

The Docusaurus build writes the site, Markdown pages, and the two agent indexes to `website/build/`. Keep the example and common errors current in the Blood sources. The site includes both from source.

The package version lives in `ctxerrors/package.blood`. The branch workflow builds and checks the package. A version tag waits for that commit's default-branch checks before it publishes a release and the ClawHub skill.
