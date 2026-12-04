#!/usr/bin/env bash
# Step 3 - run in Ubuntu (WSL).
# Installs Docker Engine and the NVIDIA Container Toolkit, and connects the two.
# Run: bash 03-ubuntu-install-docker-nvidia-toolkit.sh
set -euo pipefail

sudo -v   # ask for your Ubuntu password once, up front

# Docker Engine. The script notices WSL, recommends Docker Desktop and waits 20 seconds:
# don't press anything, let it continue.
curl -fsSL https://get.docker.com | sh
sudo usermod -aG docker "$USER"

# NVIDIA Container Toolkit, from NVIDIA's apt install guide.
curl -fsSL https://nvidia.github.io/libnvidia-container/gpgkey \
  | sudo gpg --dearmor --yes -o /usr/share/keyrings/nvidia-container-toolkit-keyring.gpg
curl -s -L https://nvidia.github.io/libnvidia-container/stable/deb/nvidia-container-toolkit.list \
  | sed 's#deb https://#deb [signed-by=/usr/share/keyrings/nvidia-container-toolkit-keyring.gpg] https://#g' \
  | sudo tee /etc/apt/sources.list.d/nvidia-container-toolkit.list > /dev/null
sudo apt-get update
sudo apt-get install -y nvidia-container-toolkit
sudo nvidia-ctk runtime configure --runtime=docker
sudo systemctl restart docker

echo
echo "Done. Next, run 04-windows-restart-ubuntu.ps1 in PowerShell so Docker works without sudo."
