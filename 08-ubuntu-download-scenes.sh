#!/usr/bin/env bash
# Step 8 - run in Ubuntu (WSL).
# Lists the Sentinel-2 passes the download script would take, then downloads them
# (about 600 MB each) from the public archive on Google Cloud. No account needed.
# Run: bash 08-ubuntu-download-scenes.sh
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/karachi.env"

cd "$GEONEMO_DIR"
python3 packs/sentinel/examples/similar-chips/fetch-scenes.py "$AREA_DIR/scenes" \
  --tile "$TILE" --start "$START" --end "$END" --list

echo
echo "Lines marked 'fetch' will download. For the Karachi box, 5 passes or fewer keeps you under 1,024 chips."
read -r -p "Download them now? [y/N] " answer
[ "$answer" = "y" ] || { echo "Nothing downloaded. Change START or END in karachi.env and run again."; exit 0; }

# If the connection drops, run this script again: finished files are skipped.
python3 packs/sentinel/examples/similar-chips/fetch-scenes.py "$AREA_DIR/scenes" \
  --tile "$TILE" --start "$START" --end "$END"
