# NEON//GRID — Hyprland dotfiles (FreeBSD + Arch)

Sci‑fi themed, keyboard‑first Hyprland desktop with terminal tools for daily use.

| Piece | Tool |
|---|---|
| Compositor | Hyprland ≥ 0.56 (Lua config: `hypr/hyprland.lua`) |
| Bar | waybar — workspaces, clock/calendar, **weather (wttr.in)**, CPU, RAM, temp, network, volume, notifications, power |
| Launcher / clipboard / cheat-sheet | wofi (`SUPER+Space`, `SUPER+V`, `SUPER+/`) |
| Notifications | swaync (`SUPER+N`) |
| Lock / idle / wallpaper | hyprlock, hypridle, hyprpaper — 5 generated sci‑fi wallpapers (`make-wallpapers.sh`), picker on `SUPER+W` (searches `~/.config/hypr/wallpapers` and `~/Pictures/wallpapers`); `hypr/scripts/get-wallpaper-bank.sh` downloads [JaKooLit/Wallpaper-Bank](https://github.com/JaKooLit/Wallpaper-Bank) (~190 images) |
| Power menu | wlogout (`SUPER+Esc`) |
| Terminal & shell | foot + zsh + starship + fzf + zoxide |
| Daily CLI apps | yazi (files), neovim, btop, cmus (music), newsboat (RSS), calcurse (calendar), ncpamixer (audio), lazygit, fastfetch, cava |

## Install
```sh
git clone https://github.com/malhejaily/hyperland-Arch-FreeBSD-Dotfiles.git ~/dotfiles && cd ~/dotfiles
./install.sh
```
The installer asks which system you're on (**Arch Linux** or **FreeBSD**, auto-detected), then confirms each step:

1. Packages — pacman + AUR (it offers to build `yay` if you have no AUR helper) / `pkg` on FreeBSD
2. System setup — ly login screen and services (FreeBSD: `system/freebsd/setup.sh`: seatd, amdgpu, sysctls, timezone)
3. Link configs into `~/.config` (existing ones are backed up as `*.bak-<date>`)
4. Session entry, generated wallpapers, NumLock at login, zsh as default shell
5. Optional: download [JaKooLit/Wallpaper-Bank](https://github.com/JaKooLit/Wallpaper-Bank) (~1 GB)

Options: `--dry-run` (show what would run), `--yes` (accept every step), `--links-only` (just link configs).
Run it as your normal user; it asks for sudo/doas itself. Then reboot and pick **Hyprland (NEON//GRID)** at the ly login screen.

## Per‑machine settings
`~/.config/hypr/session.env` is created on first install and is not tracked by git:
* `export AQ_DRM_DEVICES=/dev/dri/card1` — multi‑GPU machines: the card your monitor is on (`ls -l /dev/dri/by-path`).
* `export STEAM_FORCE_DESKTOPUI_SCALING=1.5` — Steam's UI size on a scaled monitor.
* `XFT_DPI=144` — override the X11 app DPI (default: 96 × monitor scale).

`~/.config/waybar/weather.location` — city name for weather (empty = detect from IP).

## FreeBSD notes
GPU firmware: `drm-kmod` pulls firmware for *every* GPU (~190 pkgs). After the first boot, keep only what
`kldstat | grep amdgpu_` shows is loaded and remove the `drm-kmod`/`gpu-firmware-kmod` metaports.
Sleep is disabled by default (RDNA4 GPUs fail to resume); keep it with `DISABLE_SLEEP=0`.
The setup gives the `wheel` group passwordless `doas` (used by the power menu) — skip it if you share the machine.

Security: `doas pkg upgrade` updates **both the base OS (pkgbase) and packages**; `pkg audit -F` lists known vulnerabilities.

## Arch Linux
See [system/arch/README.md](system/arch/README.md).

## Keybinds
See `hypr/keybinds.txt` or press `SUPER + /`.

## License
MIT — see [LICENSE](LICENSE). Wallpapers downloaded by `get-wallpaper-bank.sh` belong to their respective artists and are not part of this repo.
