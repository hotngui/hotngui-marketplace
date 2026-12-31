#!/bin/bash
# The app with a toast over its list, instead of the empty view.
fixtures=$(cd "$(dirname "$0")/../fixtures" && pwd) || exit 1
cp -R "$fixtures/trips-app/." . || exit 1
rm Sources/Components/EmptyStateView.swift || exit 1
cp -R "$fixtures/toast-overlay/." . || exit 1
cat >> README.md <<'END' || exit 1
- Where Apple has a standard view, we take its look, even if fonts and spacing change a little.
END
