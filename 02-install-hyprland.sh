#!/usr/bin/env bash
# Download and run the KooL Hyprland installer. Do not run this with sudo.
set -euo pipefail

target="$HOME/Ubuntu-Hyprland"

# 26.04 is the installer's newest branch; there is none for 26.10
if [[ ! -d $target ]]; then
    git clone --depth=1 -b 26.04 https://github.com/LinuxBeginnings/Ubuntu-Hyprland.git "$target"
fi
cd "$target"

# Preselect the choices from the video. NVIDIA must be ticked by hand in the menu.
cat >video-preset.sh <<'PRESET'
bluetooth="Y"
thunar="Y"
zsh="Y"
pokemon="Y"
dots="Y"
PRESET

# --install-ubuntu: use Ubuntu's Hyprland package instead of a third-party PPA
./install.sh --install-ubuntu --preset "$target/video-preset.sh" "$@"
