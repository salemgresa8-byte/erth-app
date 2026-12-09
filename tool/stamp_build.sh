#!/usr/bin/env sh
# Stamp build/web with a unique build id so browsers fetch the new release.
# Run after `flutter build web`. Usage: sh tool/stamp_build.sh [build-id]
set -e
ID="${1:-$(git rev-parse --short HEAD 2>/dev/null || echo dev)-$(date +%s)}"
for f in build/web/index.html build/web/flutter_bootstrap.js; do
  sed -i "s/__ERT_BUILD__/$ID/g" "$f"
done
grep -q "$ID" build/web/index.html && grep -q "$ID" build/web/flutter_bootstrap.js
echo "stamped build $ID"
