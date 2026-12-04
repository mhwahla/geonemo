#!/usr/bin/env bash
# Step 12 - run in Ubuntu (WSL) when you're done.
# Stops the local stack and deletes its volumes. The images stay on disk,
# so serving again later is much quicker than the first time.
# Run: bash 12-ubuntu-stop-stack.sh
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/karachi.env"

cd "$GEONEMO_DIR"
deploy/development/dev.sh down -v
