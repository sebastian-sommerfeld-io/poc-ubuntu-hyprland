# Hyprland on Ubuntu 26.10

> [!IMPORTANT]
> This repository is only a proof of concept. It is not a finished or supported product.

This guide adds the Hyprland desktop to an existing Ubuntu 26.10 installation. It follows the video
[MindBlowing UBUNTU HyprLand Setup](https://youtu.be/R29lIyA6NMI) by Ksk Royal. The video is from June 2024 and uses
Ubuntu 24.04, so the commands are adapted for 26.10.

## What will be installed

[Hyprland](https://hypr.land) is a tiling window manager for Wayland. It arranges windows automatically, has smooth
animations and is mostly controlled with the keyboard. On its own it is very bare, so the scripts use the
[KooL installer](https://github.com/LinuxBeginnings/Ubuntu-Hyprland/tree/26.04), which adds a complete, preconfigured
desktop around it:

| Part                | What you get                                                                   |
|---------------------|--------------------------------------------------------------------------------|
| Window manager      | Hyprland 0.56 from the Ubuntu repositories, with lock screen and idle handling |
| Desktop             | Waybar (top bar), Rofi (app launcher), SwayNC (notifications), Quickshell      |
| Look                | KooL dotfiles, GTK themes, fonts, wallpapers and matching colors               |
| Apps                | kitty (terminal), Thunar and Yazi (file managers), screenshot and media tools  |
| Shell (if chosen)   | zsh with Oh My Zsh, which becomes your default shell                           |
| Build tools         | Compilers, development libraries and Rust, because some parts are compiled     |
| Drivers (if chosen) | NVIDIA driver, including changes to the boot configuration                     |

GNOME stays installed. You choose between GNOME and Hyprland on the login screen.

> [!CAUTION]
> This installation does not come with a clean uninstall. It adds many packages, compiles software outside of the
> package manager and changes system and user settings. You are responsible for your own backups. Create one before
> you start. The installer's authors also do not test on Ubuntu 26.10, only on 26.04.

<!-- separates the two admonitions -->

> [!CAUTION]
> I did not get this setup to run inside a virtual machine. I tried VMware Workstation. VirtualBox will most likely fail
> too, because I had problems with Hyprland in both VMware and VirtualBox when I used Omarchy.

## Requirements

- Ubuntu 26.10 desktop with at least 10 GB of free space. Check your version with `lsb_release -a`.
- Ubuntu 26.04 also works with these scripts, with two differences: Hyprland comes from a third-party package source
  (`ppa:cppiber/hyprland`), because Ubuntu's own version is too old, and step 2 takes longer because Quickshell is
  compiled.
- The installer is downloaded to `/tmp`, but compiles in `/var/tmp/hyprland-build`. Ubuntu keeps `/tmp` in RAM, which
  is too small for the builds. You can delete `/var/tmp/hyprland-build` after the installation.
- A user with `sudo` rights. Do not run the scripts themselves with `sudo`.
- A physical machine is recommended. If you still try a virtual machine, enable 3D acceleration.

## Step 1: Prepare the system

Copy this folder to the Ubuntu system, open a terminal in it and run:

```bash
chmod +x ./*.sh
./01-prepare.sh
sudo reboot
```

This updates Ubuntu and installs the required packages.

## Step 2: Install Hyprland

Turn off automatic suspend first (**Settings > Power**), because compiling takes a while.

```bash
./02-install-hyprland.sh
```

1. Answer the first question with `y` and confirm the welcome screens.
2. A menu opens with `bluetooth`, `thunar`, `dots` and `pokemon` already selected. Change the selection with the arrow keys and the
   space bar. Keep `dots`, which is the preconfigured desktop.
3. If you have an NVIDIA GPU, also select `nvidia`. The video also selects `zsh` (shell), which is optional. `pokemon` prints
   a Pokemon in new terminals, but the installer only turns that on for `zsh`. In bash, run `pokemon-colorscripts -r`.
4. Press Tab to reach **Ok** and confirm.

Stay nearby, because the installer asks more questions:

- your password, possibly several times
- keyboard layout and similar preferences
- monitor resolution: `1` for below 1440p, `2` for 1440p and above
- if something failed: `r` retries it, `c` continues, `a` aborts

These questions are answered for you by `dots-preferences.sh`. Edit that file before step 2 to change them:

- `vim` as editor for the settings menu
- weather in Celsius
- 24-hour clock in the top bar and on the lock screen
- no additional wallpapers (a 1 GB download)

Answer `y` at the end to reboot.

## Step 3: Log in

1. On the login screen, click your username.
2. Click the gear icon at the bottom right and choose **Hyprland**.
3. Enter your password.

To return to GNOME, log out and choose **Ubuntu** in the same menu.

If Hyprland is missing or does not start, press `Ctrl + Alt + F3`, log in and run `start-hyprland` to see the error.
The installation logs are in `/tmp/hyprland-install/Ubuntu-Hyperland/Install-Logs/`. Ubuntu empties `/tmp` on every
reboot, so copy the logs first if you need them. You can run step 2 again at any time. It downloads the installer again
if needed.

## Step 4: Optional tweaks

```bash
./03-tweaks.sh
```

This sets the terminal font size to 20 and installs Chromium with the shortcut `SUPER + C`, as in the video. The
shortcut replaces the default SSH menu.

## Shortcuts

`SUPER` is the Windows key. Some shortcuts have changed since the video.

| Shortcut              | Action                                     |
|-----------------------|--------------------------------------------|
| `SUPER + H`           | Show the shortcut overview                 |
| `SUPER + SHIFT + K`   | Search all shortcuts                       |
| `SUPER + Enter`       | Terminal                                   |
| `SUPER + D`           | App launcher                               |
| `SUPER + E`           | File manager                               |
| `SUPER + Q`           | Close the window                           |
| `SUPER + A`           | Workspace overview                         |
| `SUPER + W`           | Choose a wallpaper                         |
| `SUPER + ALT + B`     | Choose the Waybar layout                   |
| `SUPER + CTRL + B`    | Choose the Waybar style                    |
| `SUPER + SHIFT + E`   | Quick settings, including the config files |
| `CTRL + ALT + P`      | Power menu                                 |
| `CTRL + ALT + Delete` | Log out                                    |

- **Wallpapers:** put your own images in `~/Pictures/wallpapers`.
- **Your own shortcuts:** edit `~/.config/hypr/UserConfigs/user_keybinds.lua`. The file contains examples.
