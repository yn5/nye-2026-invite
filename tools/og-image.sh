#!/bin/sh
# Render tools/og-image.html to og.jpg (1200x630) with headless Chrome. macOS (uses sips).
set -e
cd "$(dirname "$0")/.."
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
TMP="$(mktemp -d)"
"$CHROME" --headless=new --hide-scrollbars --force-device-scale-factor=1 --window-size=1200,630 \
  --virtual-time-budget=3000 --screenshot="$TMP/og.png" "file://$PWD/tools/og-image.html" 2>/dev/null
sips -s format jpeg -s formatOptions 82 "$TMP/og.png" --out og.jpg >/dev/null
rm -rf "$TMP"
echo "og.jpg: $(wc -c < og.jpg) bytes"
