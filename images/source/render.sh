#!/bin/sh
# Renders figures.html to ../<figure>-<theme>.png, and the translated figures to ../<language>/, with headless Chrome.
# Usage: CHROME=/path/to/chrome sh render.sh
cd "$(dirname "$0")" || exit 1
base=$(pwd -W 2>/dev/null || pwd)
draw() { # figure:height language folder
  for t in light dark; do
    "${CHROME:-google-chrome}" --headless --disable-gpu --hide-scrollbars --force-device-scale-factor=2 \
      --window-size=1200,${1#*:} --screenshot="$base/../$3${1%:*}-$t.png" "file:///$base/figures.html?f=${1%:*}&t=$t&l=$2" 2>/dev/null
  done
}
for spec in hero:640 flow:530 update:470 pick:860 sources:610 cost:376 batch:340; do draw $spec en ""; done
for l in zh-CN es pt-BR ja tr; do
  mkdir -p "../$l"
  for spec in hero:640 flow:530 update:470; do draw $spec $l "$l/"; done
done
