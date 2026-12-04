#!/usr/bin/env bash
# Step 9 - run in Ubuntu (WSL).
# Cuts the search box into 1.28 km chips and turns each one into a Clay embedding on the GPU.
# Close GPU-heavy Windows apps (ArcGIS Pro, games) first.
#
# The first run downloads the 5.16 GB Clay checkpoint and prints nothing for a while.
# It isn't stuck: check progress in a second Ubuntu tab with   du -sh ~/karachi/cache
# Don't press Ctrl+Z (it only pauses the run); if you did, type  fg  to resume.
# Run: bash 09-ubuntu-embed-scenes.sh
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/karachi.env"

cd "$GEONEMO_DIR"
packs/sentinel/examples/similar-chips/embed-scenes.sh "$AREA_DIR/scenes" "$AREA_DIR" --bbox "$BBOX"
# Ends with "Table: .../vectors/sentinel2"
