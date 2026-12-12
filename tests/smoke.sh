#!/usr/bin/env sh
set -eu
cd "$(dirname "$0")/.."
node --check app.js
grep -q 'id="view"' index.html
grep -q 'id="main-nav"' index.html
grep -q 'social-start' app.js
grep -q 'timer-toggle' app.js
grep -q 'StillNative.launchPackage' app.js
grep -q 'prefers-reduced-motion' styles.css
./scripts/build-site.sh
test -s site/index.html && test -s site/styles.css && test -s site/app.js
echo 'Smoke checks passed.'
