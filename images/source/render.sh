#!/bin/sh
# Renders figures.html to ../<figure>-<theme>.png with headless Chrome. Usage: CHROME=/path/to/chrome sh render.sh
cd "$(dirname "$0")" || exit 1
base=$(pwd -W 2>/dev/null || pwd)
for spec in hero:640 flow:530 update:470 pick:860 sources:610 cost:376 batch:340; do
  for t in light dark; do
    "${CHROME:-google-chrome}" --headless --disable-gpu --hide-scrollbars --force-device-scale-factor=2 \
      --window-size=1200,${spec#*:} --screenshot="$base/../${spec%:*}-$t.png" "file:///$base/figures.html?f=${spec%:*}&t=$t" 2>/dev/null
  done
done
