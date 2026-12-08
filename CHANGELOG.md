# Changelog

All notable changes to NEON//GRID. Versions follow [Semantic Versioning](https://semver.org):

- **MAJOR** (2.0.0) — changes that need action from you (renamed files, removed features, new requirements)
- **MINOR** (1.5.0) — new features; `git pull` and log in again
- **PATCH** (1.5.1) — fixes only

Check your version with `./install.sh --version` (or `cat VERSION`). Each version is a git tag:
`git checkout v1.4.0` gives you exactly that version, `git checkout main` returns to the latest.

---

## [2.2.2] — 2026-12-08
### Fixed
- **Network icon froze on Wi‑Fi names with spaces** (e.g. a phone hotspot named "My Phone"):
  FreeBSD's `ifconfig` puts such names in quotes, which broke the bar's JSON, so waybar kept
  showing the previous network's name, IP and speed. The FreeBSD helper now strips the quotes
  (and decodes non-ASCII names shown as hex), and the bar escapes quotes / backslashes in names.

## [2.2.1] — 2026-12-08
### Fixed
- **Wi‑Fi menu: the network you pick now sticks.** It gets the highest priority; before, two
  saved networks had the same priority and wpa_supplicant kept roaming back to the stronger one.
- The menu waits for an IP address (FreeBSD's DHCP can take ~10 s) and shows it in the
  "Connected" notification.
- The bar shows **connecting…** (amber) instead of *offline* while Wi‑Fi is joined but has no
  address yet.

### Notes
- FreeBSD's `iwlwifi` driver doesn't see 6 GHz and only some 5 GHz channels (36–48, 149–161).
  If a phone hotspot doesn't show up, set it to 2.4 GHz ("Maximize Compatibility" on iPhone).

## [2.2.0] — 2026-12-08
### Added
- **Wi‑Fi menu (FreeBSD):** click the network icon, right-click → *Wi‑Fi networks…*, or
  `SUPER + I`. Nearby networks with signal %, 󰌾 for secured ones and the current one on top;
  pick one, enter the password, done — it's remembered (as the derived key, not the password).
  *Rescan* and *Forget a saved network…* included. Arabic / non-ASCII network names display
  correctly. Lives in `os/freebsd/bin/wifi-menu`; Arch is unchanged (use the tray applet).
- `os/freebsd/setup.sh` adds `update_config=1` (+ `ctrl_interface_group=wheel`) to
  `/etc/wpa_supplicant.conf` so the menu can save networks; takes effect at the next boot.
  On an existing install add those two lines yourself and reboot.

### Fixed
- Network speed no longer shows a negative number right after the interface restarts.

## [2.1.0] — 2026-12-08
### Added
- **Sound output switcher (FreeBSD):** volume icon → right-click → *Sound output…* lists the
  headset, rear/front jacks and HDMI outputs (● = current). Switching moves what's playing
  and is remembered after reboot. Lives in `os/freebsd/bin/audio-output`; the bar shows the
  entry only on systems that have that helper, so Arch is unchanged.

## [2.0.1] — 2026-12-08
### Fixed
- Bar icon menus (right-click) no longer open half off-screen on scaled monitors: they're kept
  inside the monitor under the pointer.
- Right-clicking again closes an open menu, instead of stacking another one on top.

## [2.0.0] — 2026-12-08
### Changed — action needed
- **Arch and FreeBSD are now separated.** Everything OS-specific moved into `os/arch/` and
  `os/freebsd/`: package lists (`packages/*.txt` → `os/*/packages.txt`), system setup
  (`system/freebsd/setup.sh` → `os/freebsd/setup.sh`, new `os/arch/setup.sh`), package
  installers, and small `bin/` helpers (temperatures, network, power, updates, mixer, audio).
  Shared configs no longer check which OS they run on.
  **After `git pull`, run `./install.sh --links-only` once** to create `~/.config/neongrid/os`.
- Each OS lists the bar items it can't provide in `platform.env`. FreeBSD: GPU temperature
  (its GPU driver has no sensors) and device battery — they're no longer shown or offered.

### Fixed
- **Hiding / arranging bar icons now works.** Changes restart waybar instead of using its
  in-place reload, which rebuilt the bar wrongly (a hidden icon stayed, another vanished) and
  left duplicate scripts running. `SUPER + SHIFT + R` does the same.
- FreeBSD package list: `py312-pygobject` (`py311-gobject3` doesn't exist).
- `SUPER + A` on Arch falls back to `pulsemixer` / `wiremix` when ncpamixer (AUR) isn't installed.

## [1.5.0] — 2026-12-07
### Added
- Screenshots in the README (`docs/`).
- This changelog, a `VERSION` file, git tags for every release, and `./install.sh --version`.
  The installer banner shows the version.
- README: a **Status bar** section explaining every icon, the hidden-icons drawer and the
  drag & drop arrange window.

### Changed
- **License: MIT → GPL-3.0-or-later.** Versions up to 1.4.0 remain available under MIT.
- Arrange window: unticked *Show* boxes are now clearly visible.

## [1.4.0] — 2026-12-07
### Added
- **Media controls** on the bar: ⏮ ⏯ ⏭ buttons + title, for any player (YouTube in Chrome,
  VLC, mpv, cmus, Spotify…).
- Fixed-width title that **scrolls in its reading direction** (Arabic left → right, Latin
  right → left), pauses at the start and stops while paused. Width: `MEDIA_WIDTH`.
- **Hidden icons**: right-click any icon → *Keep on the bar* / *Move to hidden icons*. Hover the
  **◀ arrow** next to the tray to slide them out.
- **Arrange icons** window: drag & drop to reorder the bar, tick which icons are shown.

### Changed
- Network speeds use a fixed width, so the bar no longer jumps around.
- Network tooltip shows the Wi‑Fi name (via NetworkManager).
- Icons that had their own right-click action (volume mixer, Do Not Disturb, check updates) keep
  it as a second item in the new right-click menu.
- New requirement: Python GTK 3 bindings (`python-gobject` / `py3xx-gobject3`).

## [1.3.0] — 2026-12-07
### Added
- Status bar: **now playing**, **free disk space**, **wireless device battery** (mouse,
  keyboard, headset, controller), **print queue** (hidden when idle), **keep-awake** toggle.

## [1.2.0] — 2026-12-06
### Added
- **Update notifications** on the bar: pending Arch repo + AUR + Flatpak updates (FreeBSD: pkg +
  Flatpak) with a package list in the tooltip, a desktop notification when new updates appear,
  click to update in a floating terminal.
- `pacman-contrib` added to the Arch package list.

### Fixed
- Missing CPU, RAM and CPU-temperature icons in the bar.

## [1.1.0] — 2026-12-05
### Added
- `./install.sh --uninstall` — removes the config links and restores your previous configs.
- README rewritten: requirements, step-by-step install, first login, keybinds, customising,
  troubleshooting.

### Changed
- FreeBSD: `doas` is set up for the `wheel` group first; only `shutdown` is password-less
  (previously every doas command was).

## [1.0.0] — 2026-12-05
First public release.
- Hyprland (Lua config) with waybar, wofi, swaync, hyprlock/hypridle, hyprpaper, wlogout,
  foot + zsh + starship and a set of terminal apps; 5 generated NEON//GRID wallpapers.
- Interactive installer for **Arch Linux** and **FreeBSD** (OS menu + 5 confirmed steps,
  `--dry-run`, `--yes`, `--links-only`), ly login screen with NumLock on.
- Gaming: native-resolution XWayland games, VRR in fullscreen, idle-inhibit for fullscreen video.
- `ALT + Tab` window cycling (also leaves fullscreen), `SUPER + Tab` previous workspace.
- GPU temperature next to CPU temperature; Wi‑Fi / Bluetooth / USB tray tools; yazi opens
  videos in VLC.

[1.5.0]: https://github.com/malhejaily/hyperland-Arch-FreeBSD-Dotfiles/compare/v1.4.0...v1.5.0
[1.4.0]: https://github.com/malhejaily/hyperland-Arch-FreeBSD-Dotfiles/compare/v1.3.0...v1.4.0
[1.3.0]: https://github.com/malhejaily/hyperland-Arch-FreeBSD-Dotfiles/compare/v1.2.0...v1.3.0
[1.2.0]: https://github.com/malhejaily/hyperland-Arch-FreeBSD-Dotfiles/compare/v1.1.0...v1.2.0
[1.1.0]: https://github.com/malhejaily/hyperland-Arch-FreeBSD-Dotfiles/compare/v1.0.0...v1.1.0
[1.0.0]: https://github.com/malhejaily/hyperland-Arch-FreeBSD-Dotfiles/releases/tag/v1.0.0
