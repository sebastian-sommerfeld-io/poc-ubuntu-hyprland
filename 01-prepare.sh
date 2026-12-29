#!/usr/bin/env bash
# Update Ubuntu and install what the Hyprland installer needs.
set -euo pipefail

sudo add-apt-repository -y universe
sudo apt update
sudo apt upgrade -y

# Package list from the video
sudo apt install -y git wget curl golang gcc clang libdrm-dev libgtk-3-dev fzf make cmake

# Editor for the settings menu
sudo apt install -y vim

# Not in the video: Ubuntu 26.10 packages Quickshell, which saves compiling it.
# Ubuntu 26.04 does not, so there the installer in step 2 compiles it.
if apt-cache show quickshell >/dev/null 2>&1; then
    sudo apt install -y quickshell
else
    echo "No quickshell package on this Ubuntu release. Step 2 will compile it."
fi

echo "Done. Reboot now, then run ./02-install-hyprland.sh"
