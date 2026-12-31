#!/bin/bash
# The same view, as public API of a library, with parameters that Apple's view doesn't have.
fixtures=$(cd "$(dirname "$0")/../fixtures" && pwd) || exit 1
cp -R "$fixtures/trips-ui-library/." . || exit 1
cat >> README.md <<'END' || exit 1
- Where Apple has a standard view, we take its look, even if fonts and spacing change a little.
END
