#!/usr/bin/env bash
# Download and run the KooL Hyprland installer. Do not run this with sudo.
set -euo pipefail

DOTS_PREFERENCES="$(cd "$(dirname "$0")" && pwd)/dots-preferences.sh"
export DOTS_PREFERENCES
target="/tmp/hyprland-install/Ubuntu-Hyperland"

# 26.04 is the installer's newest branch; there is none for 26.10
if [[ ! -d $target ]]; then
    git clone --depth=1 -b 26.04 https://github.com/LinuxBeginnings/Ubuntu-Hyprland.git "$target"
fi
cd "$target"

# Compile on disk: /tmp is kept in RAM and is too small for the builds
export BUILD_ROOT="/var/tmp/hyprland-build"
export TMPDIR="/var/tmp"
mkdir -p "$BUILD_ROOT"

# Preselect options in the menu. Others (nvidia, zsh) can be ticked by hand.
cat >video-preset.sh <<'PRESET'
bluetooth="Y"
thunar="Y"
dots="Y"
pokemon="Y"
PRESET

# Apply dots-preferences.sh (vim, Celsius, 24h clock, no extra wallpapers) before the desktop configuration is installed
# shellcheck disable=SC2016
sed -i 's|if ! ./copy.sh; then|if ! { bash "$DOTS_PREFERENCES"; ./copy.sh; }; then|' install-scripts/dotfiles-branch.sh

# The desktop configuration needs Hyprland 0.55 or newer. Ubuntu 26.10 has 0.56.
# Ubuntu 26.04 only has 0.53, so use the installer's default PPA there.
source="--install-ubuntu"
if grep -q '^VERSION_ID="26.04"' /etc/os-release; then
    source="--install-ppa"
fi
./install.sh "$source" --preset "$target/video-preset.sh" "$@"
