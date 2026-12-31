#!/bin/bash
# The same app, for iOS 16.
fixtures=$(cd "$(dirname "$0")/../fixtures" && pwd) || exit 1
cp -R "$fixtures/trips-app/." . || exit 1
sed -i '' 's/iOS 17/iOS 16/' README.md && sed -i '' 's/17\.0/16.0/' Package.swift || exit 1
cat >> README.md <<'END' || exit 1
- Where Apple has a standard view, we take its look, even if fonts and spacing change a little.
END
