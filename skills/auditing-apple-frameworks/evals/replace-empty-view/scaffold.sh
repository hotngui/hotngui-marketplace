#!/bin/bash
# The app as it is, for iOS 17.
fixtures=$(cd "$(dirname "$0")/../fixtures" && pwd) || exit 1
cp -R "$fixtures/trips-app/." . || exit 1
cat >> README.md <<'END' || exit 1
- Where Apple has a standard view, we take its look, even if fonts and spacing change a little.
END
