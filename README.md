# NEON//GRID — Hyprland dotfiles for Arch Linux & FreeBSD

A sci-fi themed, keyboard-first [Hyprland](https://hyprland.org) desktop: neon cyan/magenta look,
a full status bar, and a set of terminal apps for everyday use. One installer sets it all up on
**Arch Linux** or **FreeBSD**.

<!-- Tip: add a screenshot here, e.g. ![NEON//GRID desktop](docs/screenshot.png) -->

---

## Contents
- [What you get](#what-you-get)
- [Requirements](#requirements)
- [Install (step by step)](#install-step-by-step)
- [First login](#first-login)
- [Keybinds](#keybinds)
- [Make it yours](#make-it-yours)
- [Update / uninstall](#update--uninstall)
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
| Everyday terminal apps | yazi (files), neovim, btop (system monitor), cmus (music), newsboat (RSS), calcurse (calendar), ncpamixer (audio), lazygit, fastfetch, cava |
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
| 2/5 System setup | Enables the **ly** login screen, NetworkManager and Bluetooth; offers to disable another login manager (e.g. SDDM, GDM) | Runs `system/freebsd/setup.sh`: seatd, GPU driver, ly login, timezone menu, sysctls |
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

| Workspaces | | System | |
|---|---|---|---|
| `SUPER + 1…0` | Go to workspace | `SUPER + L` | Lock screen |
| `SUPER + SHIFT + 1…0` | Move window there | `SUPER + Escape` | Power menu |
| `SUPER + Tab` | Previous workspace | `SUPER + SHIFT + R` | Reload config |
| `SUPER + S` | Scratchpad | `Print` | Screenshot an area (annotate) |
| `SUPER + scroll` | Cycle workspaces | `SHIFT + Print` | Screenshot full screen |

Screenshots are saved in `~/Pictures/Screenshots` and copied to the clipboard.

---

## Make it yours

All configs live in `~/dotfiles` and are **linked** into `~/.config`, so edit them in either
place. Press `SUPER + SHIFT + R` to reload Hyprland after a change; waybar reloads with
`pkill waybar && waybar &`.

| I want to… | Edit |
|---|---|
| Change keybinds, gaps, animations, window rules | `hypr/hyprland.lua` (and `hypr/keybinds.txt` for the cheat-sheet) |
| Set my monitor resolution / scale | `hypr/hyprland.lua` → the `hl.monitor` line (default: best mode, auto scale) |
| Change keyboard layout | `hypr/hyprland.lua` → `kb_layout = "us"` (e.g. `"us,ar"`) |
| Hide icons I rarely need | **Right-click the icon** → *Move to hidden icons*. Hidden icons slide out when you hover over the **◀ arrow** next to the tray; right-click the arrow to show/hide any icon (incl. the tray) |
| Reorder the bar icons | Right-click the **◀ arrow** → *Arrange icons (drag & drop)*: drag rows into the order you want, tick *Show* to keep an icon visible, then *Apply* (*Reset to default* undoes everything) |
| Change bar modules or colours | `waybar/config.jsonc`, `waybar/style.css` |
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

# Width of the scrolling song/video title (characters, default 30).
# Also raise "min-length"/"max-length" of custom/media in waybar/config.jsonc (width + 3).
export MEDIA_WIDTH=40
```

### Your bar layout
Icon order and hidden icons are saved per user in `~/.local/state/neongrid/` (`waybar-order`,
`waybar-hidden`) — not in this repo, so `git pull` never overwrites them. The bar layout is rebuilt
from them at login by `waybar/scripts/bar.sh apply` (run it yourself after editing those files).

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

**Uninstall** — remove the links and put your old configs back:
```sh
cd ~/dotfiles && ./install.sh --uninstall
```
Installed packages stay; remove them with `pacman -Rs` / `pkg delete` if you want.

---

## Troubleshooting

| Problem | Fix |
|---|---|
| Black screen or Hyprland won't start on a PC with two GPUs | Set `AQ_DRM_DEVICES` in `~/.config/hypr/session.env` to the card your monitor uses ([above](#machine-specific-settings-sessionenv)) |
| “Hyprland (NEON//GRID)” missing at login | Run `./install.sh` and answer yes to step 4; on Arch make sure ly is enabled: `systemctl status ly@tty2` |
| Games or Steam look tiny / wrong resolution on a 4K screen | Set `STEAM_FORCE_DESKTOPUI_SCALING` in `session.env`; games already render at native resolution |
| Weather shows `--` | No internet yet, or set your city in `~/.config/waybar/weather.location` |
| Updates icon shows `?` | The check failed (usually no internet yet); right-click it to check again. On FreeBSD the count uses the last catalogue from `doas pkg update` |
| GPU temperature shows `--` | Only AMD (amdgpu) and NVIDIA (`nvidia-smi`) are read |
| A config error banner appears at the top | Check it with `Hyprland --verify-config`; your last edit to `hypr/hyprland.lua` is usually the cause |
| See logs | Arch: `journalctl --user -b`; Hyprland: `hyprctl rollinglog` |

### FreeBSD notes
- **GPU firmware:** `drm-kmod` pulls firmware for *every* GPU (~190 packages). After the first
  boot, keep only what `kldstat | grep amdgpu_` shows is loaded and remove the
  `drm-kmod` / `gpu-firmware-kmod` metaports.
- **Sleep is off by default** (RDNA4 GPUs like the RX 9070 fail to resume). To keep sleep:
  `DISABLE_SLEEP=0 ./install.sh`.
- **Timezone:** pick it from the menu, or skip the menu with `TZONE=Europe/London ./install.sh`.
- **Security:** `doas` asks for your password, except for `shutdown` (so the power menu can
  reboot / power off). That rule is in `/usr/local/etc/doas.conf`.
  `doas pkg upgrade` updates **both** the base system and packages; `pkg audit -F` lists known
  vulnerabilities.

More Arch details: [system/arch/README.md](system/arch/README.md).

---

## Repository layout

```
install.sh              interactive installer (Arch / FreeBSD)
packages/               package lists (arch.txt incl. AUR line, freebsd.txt)
system/                 OS setup: freebsd/setup.sh, arch/README.md
hypr/                   Hyprland config, lock/idle, scripts (wallpapers, screenshots, power…)
waybar/ wofi/ swaync/   bar, launcher, notifications (+ waybar scripts: temps, network, weather)
wlogout/ foot/ zsh/ starship/ yazi/ btop/ cava/ fastfetch/   app configs
bin/ session/           Hyprland launcher + login-screen entry
```

---

## License

MIT — see [LICENSE](LICENSE). Wallpapers downloaded by `get-wallpaper-bank.sh` belong to their
respective artists and are not part of this repository.
