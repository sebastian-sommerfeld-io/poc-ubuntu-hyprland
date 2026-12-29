#!/usr/bin/env bash
# Update Ubuntu and install what the Hyprland installer needs.
set -euo pipefail

sudo add-apt-repository -y universe
sudo apt update
sudo apt upgrade -y

# Package list from the video
sudo apt install -y git wget curl golang gcc clang libdrm-dev libgtk-3-dev fzf make cmake

# Not in the video: without this, the installer compiles Quickshell from source
sudo apt install -y quickshell

echo "Done. Reboot now, then run ./02-install-hyprland.sh"
