#!/usr/bin/env sh
set -eu
rm -rf site
mkdir -p site
cp index.html styles.css app.js site/
echo "Built static still. app in site/"
