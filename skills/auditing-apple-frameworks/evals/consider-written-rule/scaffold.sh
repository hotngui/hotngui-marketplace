#!/bin/bash
# The same app, with a written rule against the system's view.
fixtures=$(cd "$(dirname "$0")/../fixtures" && pwd) || exit 1
cp -R "$fixtures/trips-app/." . || exit 1
cat >> README.md <<'END' || exit 1
- Empty screens keep our own `EmptyStateView`. Its layout is part of our brand: don't swap it for a system view.
END
