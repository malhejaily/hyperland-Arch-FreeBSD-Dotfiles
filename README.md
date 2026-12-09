> ## ⚠️ This repository has moved and is archived
> NEON//GRID now has a separate repository for each system:
>
> - **Arch Linux:** https://github.com/malhejaily/neongrid-hyprland-arch
> - **FreeBSD:** https://github.com/malhejaily/neongrid-hyprland-freebsd
>
> This repo stays read-only at version 2.2.2. To switch, see *Moving from the combined repo* in
> the new README.

# NEON//GRID — Hyprland dotfiles for Arch Linux & FreeBSD

A sci-fi themed, keyboard-first [Hyprland](https://hyprland.org) desktop: neon cyan/magenta look,
a full status bar, and a set of terminal apps for everyday use. One installer sets it all up on
**Arch Linux** or **FreeBSD**.

[![version](https://img.shields.io/github/v/tag/malhejaily/hyperland-Arch-FreeBSD-Dotfiles?label=version&color=ff2bd6)](CHANGELOG.md)
[![license](https://img.shields.io/badge/license-GPL--3.0-00e5ff)](LICENSE)
![Arch Linux](https://img.shields.io/badge/Arch%20Linux-supported-1793d1)
![FreeBSD](https://img.shields.io/badge/FreeBSD-supported-ab2b28)

![NEON//GRID desktop with the Arrange bar icons window open](docs/screenshot.jpg)

---

## Contents
- [What you get](#what-you-get)
- [Requirements](#requirements)
- [Install (step by step)](#install-step-by-step)
- [First login](#first-login)
- [Keybinds](#keybinds)
- [Status bar](#status-bar)
- [Make it yours](#make-it-yours)
- [Update / uninstall](#update--uninstall)
- [Versions & changelog](#versions--changelog)
- [Troubleshooting](#troubleshooting)
- [Repository layout](#repository-layout)
- [License](#license)

---

## What you get

| Piece | Tool |
|---|---|
| Window manager | **Hyprland** (Lua config: `hypr/hyprland.lua`) — tiling, animations, blur, scratchpad |
| Login screen | **ly** (terminal-style login manager), NumLock on at boot |
| Status bar | **waybar** — workspaces, clock + calendar, weather, now playing with ⏮ ⏯ ⏭ buttons and a fixed-width title that scrolls in its reading direction (any player: YouTube, VLC, cmus…), CPU, RAM, free disk space, CPU/GPU temperature, network, volume, wireless mouse/keyboard battery, print queue, **pending updates** (click to update), keep-awake toggle, tray, notifications, power |
| App launcher, clipboard, cheat-sheet | **wofi** |
| Notifications | **swaync** |
| Lock, idle, wallpaper | **hyprlock** (locks after 10 min idle), **hypridle**, **hyprpaper** + wallpaper picker with thumbnails |
| Power menu | **wlogout** — lock, logout, reboot, shutdown |
| Terminal & shell | **foot** + **zsh** (autosuggestions, syntax highlighting) + **starship** prompt + fzf + zoxide |
| Everyday terminal apps | yazi (files), neovim, btop (system monitor), cmus (music), newsboat (RSS), calcurse (calendar), ncpamixer / pulsemixer (audio), lazygit, fastfetch, cava |
| Screenshots | grim + slurp + swappy (draw on them before saving) |

Five sci-fi wallpapers are generated on install. Optionally the installer downloads ~150 more
from [JaKooLit/Wallpaper-Bank](https://github.com/JaKooLit/Wallpaper-Bank).

---

## Requirements

| | Arch Linux | FreeBSD |
|---|---|---|
| System | Up-to-date Arch (any kernel) | FreeBSD 15 (tested on 15.1, pkgbase) |
| GPU | AMD or Intel work out of the box. NVIDIA needs its own driver setup first ([Hyprland wiki](https://wiki.hyprland.org/Nvidia/)) | AMD (`amdgpu`), set up by the installer |
| Hyprland | 0.56 or newer (uses the Lua config) | same |
| Account | A normal user with `sudo` rights | A normal user + the root password once (see step 1) |
| Network | Internet connection (packages are downloaded) | same |

> 💡 Already using another desktop (KDE, GNOME…)? That's fine — Hyprland is added as an extra
> session. The installer only replaces your login manager if you say yes.

---

## Install (step by step)

### 1. Get the files

**Arch Linux**
```sh
sudo pacman -S --needed git
git clone https://github.com/malhejaily/hyperland-Arch-FreeBSD-Dotfiles.git ~/dotfiles
cd ~/dotfiles
```

**FreeBSD** — first time only, give your user admin rights through `doas`
(enter the **root** password), then **log out and back in**:
```sh
su -m root -c "pkg install -y git doas && pw groupmod wheel -m $(id -un) && echo 'permit persist :wheel' >> /usr/local/etc/doas.conf"
```
Then:
```sh
git clone https://github.com/malhejaily/hyperland-Arch-FreeBSD-Dotfiles.git ~/dotfiles
cd ~/dotfiles
```

### 2. (Optional) Preview first
See every command the installer would run, without changing anything:
```sh
./install.sh --dry-run --yes
```

### 3. Run the installer
Run it as **your normal user** (not root) — it asks for your password when it needs it.
```sh
./install.sh
```

It shows the NEON//GRID banner and asks which system you're on — your system is pre-selected,
just press **Enter**:
```
Which system are you installing on?
  1) Arch Linux
  2) FreeBSD
Choose 1 or 2 [detected: 1]:
```

Then it asks **yes/no before each step** (Enter = yes):

| Step | Arch Linux | FreeBSD |
|---|---|---|
| 1/5 Packages | pacman packages + AUR extras (offers to build `yay` if you have no AUR helper) | `pkg` packages |
| 2/5 System setup | Runs `os/arch/setup.sh`: enables the **ly** login screen, NetworkManager and Bluetooth; offers to disable another login manager (e.g. SDDM, GDM) | Runs `os/freebsd/setup.sh`: seatd, GPU driver, ly login, timezone menu, sysctls |
| 3/5 Link configs | Links each config folder into `~/.config` — **your existing configs are kept** as `*.bak-<date>` | same |
| 4/5 Session & extras | Adds “Hyprland (NEON//GRID)” to the login screen, generates wallpapers, NumLock on, offers zsh as your shell | same |
| 5/5 Wallpaper-Bank | Optional ~1 GB wallpaper download (skip with `n`) | same |

Installer options:

| Option | What it does |
|---|---|
| `--dry-run` | Show what would run, change nothing |
| `--yes` | Answer yes to every step (no questions) |
| `--links-only` | Only link the configs (packages already installed) |
| `--uninstall` | Remove the links and restore your previous configs |

### 4. Reboot
```sh
sudo reboot          # FreeBSD: doas reboot
```
At the **ly** login screen, choose **Hyprland (NEON//GRID)** (use ←/→ to change session),
type your password, and press Enter.

---

## First login

1. Press **`SUPER + /`** — a cheat-sheet of every shortcut. (`SUPER` is the Windows key.)
2. Press **`SUPER + Return`** to open a terminal, **`SUPER + Space`** to launch apps.
3. Press **`SUPER + W`** to choose a wallpaper.
4. Wi-Fi, Bluetooth and USB drives: use the icons in the **tray** on the right of the bar
   (Arch; on FreeBSD the bar shows network status).
5. Check your machine-specific settings — see [Make it yours](#make-it-yours) (multi-GPU
   machines and 4K screens in particular).

---

## Keybinds

`SUPER` = Windows key. Full list on screen with **`SUPER + /`** (source: [`hypr/keybinds.txt`](hypr/keybinds.txt)).

| Apps | | Windows | |
|---|---|---|---|
| `SUPER + Return` | Terminal | `SUPER + Q` | Close window |
| `SUPER + Space` | App launcher | `SUPER + F` | Fullscreen |
| `SUPER + E` | File manager (yazi) | `SUPER + T` | Float / tile |
| `SUPER + B` | System monitor | `SUPER + ←↑→↓` | Move focus |
| `SUPER + M` | Music (cmus) | `SUPER + SHIFT + ←↑→↓` | Swap windows |
| `SUPER + V` | Clipboard history | `SUPER + mouse drag` | Move (left) / resize (right) |
| `SUPER + N` | Notifications | `ALT + Tab` | Cycle windows (also leaves fullscreen) |
| `SUPER + I` | Wi‑Fi networks (FreeBSD) | | |

| Workspaces | | System | |
|---|---|---|---|
| `SUPER + 1…0` | Go to workspace | `SUPER + L` | Lock screen |
| `SUPER + SHIFT + 1…0` | Move window there | `SUPER + Escape` | Power menu |
| `SUPER + Tab` | Previous workspace | `SUPER + SHIFT + R` | Reload config |
| `SUPER + S` | Scratchpad | `Print` | Screenshot an area (annotate) |
| `SUPER + scroll` | Cycle workspaces | `SHIFT + Print` | Screenshot full screen |

Screenshots are saved in `~/Pictures/Screenshots` and copied to the clipboard.

---

## Status bar

![Bar centre: clock, weather and media controls](docs/bar-center.png)
![Bar right side: system icons, hidden-icons arrow, tray and power](docs/bar-right.png)

| Icon | Shows | Click | Right-click |
|---|---|---|---|
| 󰣇 Launcher | — | App launcher | Keybind cheat-sheet |
| Clock | Time (calendar on hover) | Switch to date | — |
| Weather | Temperature (forecast on hover) | Full forecast in a terminal | Icon menu |
| ⏮ ⏯ ⏭ + title | Now playing in any app (YouTube, VLC, cmus…); long titles scroll in their reading direction | Buttons control playback; scroll on the title = next / previous | Icon menu |
| CPU / RAM | Usage % (amber / red when high) | btop | Icon menu |
| Disk | Free space on `/` | Disk overview (duf) | Icon menu |
| CPU / GPU temp | Temperature (amber / red when hot). GPU: Arch only — FreeBSD's GPU driver has no sensors, so the item isn't offered there | — | Icon menu |
| Network | Fixed-width ↓ / ↑ speed, Wi‑Fi name on hover | Wi‑Fi menu (FreeBSD; on Arch use the tray's network applet) | Icon menu + *Wi‑Fi networks…* |
| Volume | Volume % | Mute | Menu → open mixer; **Sound output…** (FreeBSD) picks headset / speakers / HDMI |
| Device battery | Wireless mouse / keyboard / headset battery (lowest shown). Arch only | — | Icon menu |
| Print queue | Jobs printing (hidden when idle) | Printer settings | Icon menu |
| Updates | Pending updates (✓ when up to date) | Update everything | Menu → check now |
| Keep awake | ☕ glows when the screen won't lock | Toggle | Icon menu |
| **◀ arrow** | Your hidden icons — **hover** to slide them out | — | Show / hide list + **Arrange icons** |
| Tray | Wi‑Fi, Bluetooth, USB drives… | App menus | App menus |
| Notifications / Power | Notification centre, power menu | Open | DND (via menu) |

### Hide icons you rarely need
**Right-click an icon** → *Move to hidden icons ◀* (one click). It moves behind the **◀ arrow**
next to the tray; **hover the arrow** and hidden icons slide out. Right-click a hidden icon →
*Keep on the bar* to bring it back. Icons that already had a right-click action (volume mixer,
sound output, Do Not Disturb, check for updates) keep it in that menu. Right-click again (or press
`Esc`) to close a menu without choosing.

### Arrange icons (drag & drop)
Right-click the **◀ arrow** → **Arrange icons (drag & drop)…**

- Drag rows by the ⠿ handle — top of the list = left on the bar.
- Tick **Show** to keep an icon on the bar, untick to hide it behind the arrow.
- **Apply** saves, **Reset to default** restores the original order with everything shown.

### Update notifications
The updates icon checks every 30 minutes (Arch repos + AUR + Flatpak, or pkg + Flatpak on
FreeBSD), lists the packages on hover and sends a desktop notification when new updates appear.
Click it to update in a floating terminal.

---

## Make it yours

All configs live in `~/dotfiles` and are **linked** into `~/.config`, so edit them in either
place. Press `SUPER + SHIFT + R` after a change: it reloads Hyprland and restarts the bar.

| I want to… | Edit |
|---|---|
| Change keybinds, gaps, animations, window rules | `hypr/hyprland.lua` (and `hypr/keybinds.txt` for the cheat-sheet) |
| Set my monitor resolution / scale | `hypr/hyprland.lua` → the `hl.monitor` line (default: best mode, auto scale) |
| Change keyboard layout | `hypr/hyprland.lua` → `kb_layout = "us"` (e.g. `"us,ar"`) |
| Hide icons I rarely need | **Right-click the icon** → *Move to hidden icons*. Hidden icons slide out when you hover over the **◀ arrow** next to the tray; right-click the arrow to show/hide any icon (incl. the tray) |
| Reorder the bar icons | Right-click the **◀ arrow** → *Arrange icons (drag & drop)*: drag rows into the order you want, tick *Show* to keep an icon visible, then *Apply* (*Reset to default* undoes everything) |
| Change bar modules or colours | `waybar/config.jsonc`, `waybar/style.css` |
| Support something only on one OS | `os/<os>/bin/` (helpers) and `os/<os>/platform.env` (`BAR_UNSUPPORTED` hides bar items that OS can't show) |
| Set my weather city | `echo "London" > ~/.config/waybar/weather.location` (empty = detect from IP) |
| Change the lock timeout | `hypr/hypridle.conf` (`timeout = 600` seconds) |
| Add my own wallpapers | Put images in `~/Pictures/wallpapers/` (subfolders are fine) and press `SUPER + W` |

### Machine-specific settings (session.env)
Created on first install and **not tracked by git**, so your settings survive updates.
Uncomment what you need, then log out and back in:

```sh
# Two GPUs (e.g. laptop iGPU + dGPU, or desktop CPU graphics + graphics card):
# use the card your monitor is plugged into. Find it with: ls -l /dev/dri/by-path
export AQ_DRM_DEVICES=/dev/dri/card1

# 4K / scaled monitor: make Steam's window the right size (match your scale)
export STEAM_FORCE_DESKTOPUI_SCALING=1.5

# Text size of older X11 apps (default: 96 × your monitor scale)
XFT_DPI=144

# Width of the scrolling song/video title (characters, default 24).
# Also raise "min-length"/"max-length" of custom/media in waybar/config.jsonc (width + 3).
export MEDIA_WIDTH=40
```

### Your bar layout
Icon order and hidden icons are saved per user in `~/.local/state/neongrid/` (`waybar-order`,
`waybar-hidden`) — not in this repo, so `git pull` never overwrites them. The bar layout is rebuilt
from them at login by `waybar/scripts/bar.sh apply` (run it yourself after editing those files;
it restarts waybar).

### Shell aliases to know
The zsh config swaps some classic commands for modern ones: `ls`→`eza`, `cat`→`bat`,
`du`→`dust`, `df`→`duf`, `ps`→`procs`, `top`→`btop`, `vim`→`nvim`.
The original is always available with `command`, e.g. `command ps aux`.

---

## Update / uninstall

**Update**
```sh
cd ~/dotfiles && git pull
```
Configs are links, so changes apply right away (reload with `SUPER + SHIFT + R`).
If the package list changed, run `./install.sh` again and answer yes to step 1 only.
Coming from 1.x: run `./install.sh --links-only` once (it adds the `~/.config/neongrid/os` link).

**Uninstall** — remove the links and put your old configs back:
```sh
cd ~/dotfiles && ./install.sh --uninstall
```
Installed packages stay; remove them with `pacman -Rs` / `pkg delete` if you want.

---

## Versions & changelog

Every release has a version number (`MAJOR.MINOR.PATCH`) and a matching git tag. What changed in
each version — and what to expect when you update — is in **[CHANGELOG.md](CHANGELOG.md)**.

| Version change | Meaning | What you do |
|---|---|---|
| **PATCH** (1.5.0 → 1.5.1) | Fixes only | `git pull` |
| **MINOR** (1.4 → 1.5) | New features, nothing breaks | `git pull`, then log out and in |
| **MAJOR** (1.x → 2.0) | Something needs your action | Read the changelog entry first |

```sh
cd ~/dotfiles
./install.sh --version          # the version you have
git fetch --tags && git tag     # all released versions
git checkout v1.4.0             # use a specific version …
git checkout main               # … or go back to the latest
```

---

## Troubleshooting

| Problem | Fix |
|---|---|
| Black screen or Hyprland won't start on a PC with two GPUs | Set `AQ_DRM_DEVICES` in `~/.config/hypr/session.env` to the card your monitor uses ([above](#machine-specific-settings-sessionenv)) |
| “Hyprland (NEON//GRID)” missing at login | Run `./install.sh` and answer yes to step 4; on Arch make sure ly is enabled: `systemctl status ly@tty2` |
| Games or Steam look tiny / wrong resolution on a 4K screen | Set `STEAM_FORCE_DESKTOPUI_SCALING` in `session.env`; games already render at native resolution |
| Weather shows `--` | No internet yet, or set your city in `~/.config/waybar/weather.location` |
| Updates icon shows `?` | The check failed (usually no internet yet); right-click it to check again. On FreeBSD the count uses the last catalogue from `doas pkg update` |
| GPU temperature shows `--` | Arch: only AMD (amdgpu) and NVIDIA (`nvidia-smi`) are read. FreeBSD has no GPU sensors, so the item is hidden there |
| A config error banner appears at the top | Check it with `Hyprland --verify-config`; your last edit to `hypr/hyprland.lua` is usually the cause |
| See logs | Arch: `journalctl --user -b`; Hyprland: `hyprctl rollinglog` |

### FreeBSD notes
- **GPU firmware:** `drm-kmod` pulls firmware for *every* GPU (~190 packages). After the first
  boot, keep only what `kldstat | grep amdgpu_` shows is loaded and remove the
  `drm-kmod` / `gpu-firmware-kmod` metaports.
- **Sleep is off by default** (RDNA4 GPUs like the RX 9070 fail to resume). To keep sleep:
  `DISABLE_SLEEP=0 ./install.sh`.
- **Wi‑Fi:** click the network icon (or `SUPER + I`) for nearby networks with signal % and 󰌾 for
  secured ones. Pick one, type the password, and it connects and remembers it (only the derived
  key is stored, not the password). *Forget a saved network…* removes one. Uses `wpa_cli`; the
  installer adds `update_config=1` to `/etc/wpa_supplicant.conf` so new networks can be saved.
  The network you pick last gets the highest priority. FreeBSD's Wi‑Fi driver doesn't see 6 GHz
  and only some 5 GHz channels — if a phone hotspot doesn't appear, switch it to 2.4 GHz.
- **Sound output:** FreeBSD sends sound to one device at a time (`hw.snd.default_unit`).
  Right-click the volume icon → *Sound output…* to switch (headset, rear/front jack, HDMI);
  it moves what's playing and remembers the choice. A USB headset plugged in after login
  appears after logging in again.
- **Timezone:** pick it from the menu, or skip the menu with `TZONE=Europe/London ./install.sh`.
- **Security:** `doas` asks for your password, except for `shutdown` (so the power menu can
  reboot / power off). That rule is in `/usr/local/etc/doas.conf`.
  `doas pkg upgrade` updates **both** the base system and packages; `pkg audit -F` lists known
  vulnerabilities.

More Arch details: [os/arch/README.md](os/arch/README.md).

---

## Repository layout

```
install.sh              interactive installer (Arch / FreeBSD)
VERSION, CHANGELOG.md   current version and what changed in each release
docs/                   screenshots used in this README
os/arch/  os/freebsd/    everything OS-specific, one folder per OS:
  packages.txt            package list (Arch: incl. the "# AUR:" line)
  install-packages.sh     installs that list (pacman + AUR / pkg)
  setup.sh                system setup: login screen, services (FreeBSD: GPU driver, sysctls…)
  platform.env            bar items the OS can't provide, session folder
  bin/                    small helpers: cpu-temp, gpu-temp, net-info, dev-battery, power,
                          updates-list, upgrade, mixer, session-start, audio-output + wifi-menu (FreeBSD)
                        install.sh links the right one to ~/.config/neongrid/os; the shared
                        configs below only call ~/.config/neongrid/os/bin/… (no OS checks)
hypr/                   Hyprland config, lock/idle, scripts (wallpapers, screenshots, power…)
waybar/ wofi/ swaync/   bar, launcher, notifications (+ waybar scripts: temps, network, weather)
wlogout/ foot/ zsh/ starship/ yazi/ btop/ cava/ fastfetch/   app configs
bin/ session/           Hyprland launcher + login-screen entry
```

---

## License

**GPL-3.0-or-later** — see [LICENSE](LICENSE). You may use, change and share these dotfiles; if you
share a modified version, it must stay under the GPL and include its source. Versions up to 1.4.0
were released under MIT.

Wallpapers downloaded by `get-wallpaper-bank.sh` belong to their respective artists and are not
part of this repository.
