#!/usr/bin/env bash
# Swap the A&B Energy Dash build into the Pages site. Usage: ./publish.sh [path]
set -euo pipefail
SRC=${1:-/home/adam/Projects/adam-os-muse/.state/edison-workdir/a-b-energy-dash.html}
WANT=4d39eb62a028747b6b7d5d6359fabfb56123195d80a094097c36986fcef60e64
cd "$(dirname "$0")"
[ "$(sha256sum "$SRC" | cut -d' ' -f1)" = "$WANT" ] || { echo "sha mismatch: $SRC"; exit 1; }
[ "$(stat -c %s "$SRC")" = 900408 ] || { echo "size mismatch"; exit 1; }
cp "$SRC" index.html
git add index.html publish.sh && git commit -qm "Publish A&B Energy Dash build 4d39eb62 (A&B crew names)" && git push -q
echo "pushed; https://spaceroxdao.github.io/ab-energy-dash/"
