#!/bin/sh
# Point index.html at the current style.css / script.js (?v=<first 8 hex of sha256>), so browsers
# fetch the new file right after a deploy instead of using their cached copy. Run from the repo root.
set -e
[ -f index.html ] || { echo "bump-versions: index.html not found (run from the repo root)" >&2; exit 1; }
for f in style.css script.js; do
  [ -f "$f" ] || { echo "bump-versions: $f not found (run from the repo root)" >&2; exit 1; }
  v=$(sha256sum "$f" | cut -c1-8)
  sed -i "s#\"$f[^\"]*\"#\"$f?v=$v\"#" index.html
  echo "$f -> ?v=$v"
done
