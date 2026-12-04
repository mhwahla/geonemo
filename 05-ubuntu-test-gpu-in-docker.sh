#!/usr/bin/env bash
# Step 5 - run in Ubuntu (WSL).
# Checks that Ubuntu and Docker containers can use the GPU, and that the Docker tools are there.
# Run: bash 05-ubuntu-test-gpu-in-docker.sh
set -euo pipefail

echo "== GPU seen from Ubuntu"
nvidia-smi

echo "== GPU seen from a container (the first run downloads the CUDA image)"
docker run --rm --gpus all nvidia/cuda:13.0.2-runtime-ubuntu24.04 nvidia-smi

echo "== Docker tools"
docker compose version
docker buildx version
docker info | grep -i nvidia

echo
echo "All checks passed."
