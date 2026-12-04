#!/usr/bin/env bash
# Step 11 - run in Ubuntu (WSL).
# Finds the chips most like the example ship, records the answer as a GKB finding,
# saves the matches as one picture and opens it in Windows.
# Run: bash 11-ubuntu-search-and-show-matches.sh        (14 matches)
#      bash 11-ubuntu-search-and-show-matches.sh 40     (any number from 1 to 49)
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/karachi.env"
LIMIT="${1:-14}"

cd "$GEONEMO_DIR"
.venv/bin/python docs/examples/similar_chips_tour.py "$AREA_DIR/vectors/geonemo-scope.json" \
  --near "$NEAR" --date "$SHIP_DATE" --limit "$LIMIT"
packs/sentinel/examples/similar-chips/show-matches.sh "$AREA_DIR/vectors/matches.json" "$AREA_DIR/scenes"

explorer.exe "$(wslpath -w "$AREA_DIR/vectors/matches.png")" || true
echo
echo "Explore the finding and the chips in the console: http://127.0.0.1:3101"
