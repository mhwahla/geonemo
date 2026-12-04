#!/usr/bin/env bash
# Step 7 - run in Ubuntu (WSL).
# Builds GeoNeMo's pipeline image: cuGeo compiled from source, Clay v1.5 and cuVS, about 16 GB.
# The build doesn't use the GPU. Most of the time is downloading, so keep the laptop plugged in.
# Run: bash 07-ubuntu-build-pipeline-image.sh
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/karachi.env"

cd "$GEONEMO_DIR"
packs/sentinel/examples/similar-chips/build-pipeline-image.sh   # ends with "Built geonemo-pipeline:local"
docker images geonemo-pipeline
