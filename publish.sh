#!/usr/bin/env bash
# Swap the A&B Energy Dash build into the Pages site. Usage: ./publish.sh [path]
set -euo pipefail
SRC=${1:-/home/adam/Projects/adam-os-muse/.state/edison-workdir/a-b-energy-dash.html}
WANT=bfe262a1c749ccbd5e84806be920a9c719a7ce3b3ce7513df44c5de0a04ade66
cd "$(dirname "$0")"
[ "$(sha256sum "$SRC" | cut -d' ' -f1)" = "$WANT" ] || { echo "sha mismatch: $SRC"; exit 1; }
[ "$(stat -c %s "$SRC")" = 913472 ] || { echo "size mismatch"; exit 1; }
cp "$SRC" index.html
git add index.html publish.sh && git commit -qm "Publish A&B Energy Dash build bfe262a1 (all 14 A&B team members playable)" && git push -q
echo "pushed; https://spaceroxdao.github.io/ab-energy-dash/"
