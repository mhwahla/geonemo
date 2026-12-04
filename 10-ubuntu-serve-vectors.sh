#!/usr/bin/env bash
# Step 10 - run in Ubuntu (WSL).
# Serves the embeddings on GeoNeMo's local stack so they can be searched.
# The first run downloads and builds about 18 GB of images.
# If it stops on a network or DNS error, run this script again: Docker reuses the finished layers.
# Run: bash 10-ubuntu-serve-vectors.sh
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/karachi.env"

cd "$GEONEMO_DIR"
packs/sentinel/examples/similar-chips/serve-table.sh "$AREA_DIR/vectors/sentinel2"
# Ends with "Dataset s2-sample is searchable."
