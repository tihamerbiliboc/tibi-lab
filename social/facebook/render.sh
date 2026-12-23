#!/bin/bash
# Renders post-images.html into images/NN-name.png (1200x630) with headless Chrome.
set -euo pipefail
cd "$(dirname "$0")"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
names=(intro story-taler-launch home-hive-warranty word-of-the-day receipt-tip how-it-works question for-adults octavoo covra privacy feedback internationals-in-denmark christmas-gift covra-launch)
mkdir -p images
for i in "${!names[@]}"; do
  n=$((i + 1))
  out="images/$(printf '%02d' "$n")-${names[$i]}.png"
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --allow-file-access-from-files \
    --force-device-scale-factor=1 --window-size=1200,630 --virtual-time-budget=8000 \
    --screenshot="$PWD/$out" "file://$PWD/post-images.html?n=$n" >/dev/null 2>&1
  echo "$out"
done

# Page cover photo (1640x624)
"$CHROME" --headless=new --disable-gpu --hide-scrollbars --allow-file-access-from-files \
  --force-device-scale-factor=1 --window-size=1640,624 --virtual-time-budget=8000 \
  --screenshot="$PWD/cover.png" "file://$PWD/cover.html" >/dev/null 2>&1
echo "cover.png"
