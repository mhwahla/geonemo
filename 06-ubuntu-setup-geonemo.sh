#!/usr/bin/env bash
# Step 6 - run in Ubuntu (WSL).
# Installs git and uv, clones GeoNeMo, installs its Python packages and prepares the skills catalog.
# Run: bash 06-ubuntu-setup-geonemo.sh
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/karachi.env"

sudo apt-get install -y git

if ! command -v uv > /dev/null; then
  curl -LsSf https://astral.sh/uv/install.sh | sh
fi
[ -f "$HOME/.local/bin/env" ] && source "$HOME/.local/bin/env"
uv --version   # GeoNeMo needs uv 0.12.5 or later

if [ ! -d "$GEONEMO_DIR/.git" ]; then
  git clone https://github.com/NVIDIA/geonemo.git "$GEONEMO_DIR"
fi
cd "$GEONEMO_DIR"
uv sync --locked --all-packages --extra dev --python 3.12
sh ci/prepare-public-skills.sh   # should end with "Installed the local skills catalog"

mkdir -p "$AREA_DIR"
echo
echo "GeoNeMo is ready in $GEONEMO_DIR. Run data goes to $AREA_DIR."
