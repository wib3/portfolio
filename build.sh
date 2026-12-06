#!/usr/bin/env sh
# Wrap the artifact fragment in index.html into a standalone page for static hosting.
set -eu
cd "$(dirname "$0")"
mkdir -p public
if [ -d assets ]; then
  mkdir -p public/assets
  cp -R assets/. public/assets/
fi
{
  printf '<!doctype html>\n<html lang="en">\n<head>\n<meta charset="utf-8">\n'
  printf '<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">\n'
  awk '
    /<\/style>/ { print; print "</head>\n<body>"; next }
    { print }
    END { print "</body>\n</html>" }
  ' index.html
} > public/index.html
printf 'Built %s\n' "$(pwd)/public/index.html"
