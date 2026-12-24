#!/usr/bin/env bash
# Swap the A&B Energy Dash build into the Pages site. Usage: ./publish.sh [path]
set -euo pipefail
SRC=${1:-/home/adam/Projects/adam-os-muse/.state/edison-workdir/a-b-energy-dash.html}
WANT=f04512995966fe4ad2f851ed463c68b9e298b0a0d6518f2e4d202e8b76945073
cd "$(dirname "$0")"
[ "$(sha256sum "$SRC" | cut -d' ' -f1)" = "$WANT" ] || { echo "sha mismatch: $SRC"; exit 1; }
[ "$(stat -c %s "$SRC")" = 900323 ] || { echo "size mismatch"; exit 1; }
cp "$SRC" index.html
git add index.html && git commit -qm "Publish A&B Energy Dash build f0451299" && git push -q
echo "pushed; https://spaceroxdao.github.io/ab-energy-dash/"
