#!/bin/bash
# The drawings of the manual, from their sources: each SVG beside this
# script is drawn by a browser without a window and kept as a PNG of the
# same name one directory up, which is what the pages show. Run after a
# drawing is changed.
#
#   images/drawings/render.sh
#
# It needs Chrome or Chromium on the path. The pictures are one and a
# half times the drawing's own size, 1800 dots wide, for the 900 the
# pages show them at.
set -euo pipefail
cd "$(dirname "$0")"
browser=""
for name in google-chrome google-chrome-stable chromium chromium-browser; do
  if command -v "$name" > /dev/null; then browser=$name; break; fi
done
[ -n "$browser" ] || { echo "render: no Chrome or Chromium on the path" >&2; exit 1; }
for drawing in *.svg; do
  name=${drawing%.svg}
  read -r width height < <(sed -n 's/.*viewBox="0 0 \([0-9]*\) \([0-9]*\)".*/\1 \2/p' "$drawing" | head -n 1)
  "$browser" --headless=new --no-sandbox --disable-gpu --hide-scrollbars \
    --force-device-scale-factor=1.5 --window-size="$width,$height" \
    --default-background-color=00000000 \
    --screenshot="$PWD/../$name.png" "file://$PWD/$drawing" > /dev/null 2>&1
  [ -s "../$name.png" ] || { echo "render: $drawing was not drawn" >&2; exit 1; }
  echo "[OK] images/$name.png"
done
