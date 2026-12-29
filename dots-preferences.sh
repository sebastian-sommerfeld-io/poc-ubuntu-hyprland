#!/usr/bin/env bash
# Preset answers for the desktop configuration. Step 2 runs this automatically
# inside the downloaded configuration. If a question changes upstream, the
# installer simply asks it again.
set -euo pipefail

# Editor for the settings menu (SUPER + SHIFT + E): vim
sed -i -E '/ vim|\}vim\$/s|EDITOR_CHOICE </dev/tty|EDITOR_CHOICE <<<y|; /Enter VISUAL/s|</dev/tty|<<<vim|' scripts/lib_apps.sh
sed -i -E 's/^-- (KOOLDOTS_DEFAULTS\.(edit|visual) = ).*/\1"vim"/' config/hypr/UserConfigs/user_defaults.lua

# Weather in Celsius
sed -i '/Fahrenheit (F) or Celsius/s/WEATHER_UNITS$/WEATHER_UNITS <<<c/' copy.sh

# 24h clock. Some clocks use AM/PM by default, so change those as well.
sed -i 's/^    read answer$/    read answer <<<n/' scripts/lib_prompts.sh
sed -i -E 's|^(\s*)("format":.*%I)|\1//\2|; s|^(\s*)//\s*("format":.*%H)|\1\2|' config/hypr/waybar/Modules{,Vertical}
sed -i 's/%I:%M %p/%H:%M/; s/%S %p/%S/' config/hypr/hyprlock*.conf config/hypr/waybar/configs/*

# No additional wallpapers (1 GB)
sed -i 's/! read -r WALL;/! read -r WALL <<<n;/' copy.sh
