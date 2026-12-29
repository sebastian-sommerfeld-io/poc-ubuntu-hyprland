#!/usr/bin/env bash
# Optional tweaks from the video: larger terminal font, Chromium on SUPER + C.
set -euo pipefail

config="$HOME/.config/hypr/UserConfigs"

sed -i 's/^font_size .*/font_size 20/' "$config/kitty.conf"

sudo snap install chromium
if ! grep -q 'exec_cmd("chromium")' "$config/user_keybinds.lua"; then
    cat >>"$config/user_keybinds.lua" <<'LUA'

unbind("SUPER", "C")
bind("SUPER", "C", exec_cmd("chromium"), { description = "Chromium browser" })
LUA
fi

echo "Done. Open a new terminal to see the larger font."
