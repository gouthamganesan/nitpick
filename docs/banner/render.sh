#!/bin/sh
# Renders docs/banner/banner.html to docs/banner.png at 2x.
# Refuses to write the PNG if the page's bounds guard reports a problem.
set -eu

here=$(cd "$(dirname "$0")" && pwd)
chrome="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
flags="--headless=new --disable-gpu --hide-scrollbars --allow-file-access-from-files --virtual-time-budget=3000"

check=$("$chrome" $flags --window-size=1280,400 --dump-dom "file://$here/banner.html" 2>/dev/null \
  | sed -n 's/.*data-check="\([^"]*\)".*/\1/p' | head -1)

if [ "$check" != "ok" ]; then
  echo "banner: bounds guard failed: ${check:-no result (page did not finish loading)}" >&2
  exit 1
fi

"$chrome" $flags --force-device-scale-factor=2 --window-size=1280,400 \
  --screenshot="$here/../banner.png" "file://$here/banner.html" 2>/dev/null
echo "banner: wrote docs/banner.png"
