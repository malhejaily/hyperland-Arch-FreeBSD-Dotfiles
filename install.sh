#!/bin/sh
# NEON//GRID installer — Arch Linux & FreeBSD
#
#   ./install.sh               interactive: pick OS, then confirm each step
#   ./install.sh --yes         same, answer "yes" to every step (OS still auto-detected)
#   ./install.sh --links-only  only link configs into ~/.config (old default behaviour)
#   ./install.sh --dry-run     show what would run, change nothing
#   ./install.sh --uninstall   remove the config links and restore your backups
#   ./install.sh --version     show the installed NEON//GRID version (see CHANGELOG.md)
#
# Run as your normal user (not root); it asks for sudo/doas when needed.
set -e
DOT=$(cd "$(dirname "$0")" && pwd)
STAMP=$(date +%Y%m%d-%H%M%S)
VERSION=$(cat "$DOT/VERSION" 2>/dev/null || echo unknown)
YES=0; DRY=0; LINKS_ONLY=0; UNINSTALL=0
for a in "$@"; do
  case "$a" in
    --yes|-y) YES=1 ;; --dry-run|-n) DRY=1 ;; --links-only) LINKS_ONLY=1 ;; --uninstall) UNINSTALL=1 ;;
    --packages) ;;   # old flag: packages are now an interactive step
    -h|--help) sed -n '2,11p' "$0"; exit 0 ;;
    -v|--version) echo "NEON//GRID $VERSION"; exit 0 ;;
    *) echo "unknown option: $a"; exit 1 ;;
  esac
done

# ---------- helpers ----------
C='\033[1;36m'; M='\033[1;35m'; R='\033[1;31m'; N='\033[0m'
say()  { printf "${C}::${N} %s\n" "$*"; }
step() { printf "\n${M}==>${N} %s\n" "$*"; }
die()  { printf "${R}error:${N} %s\n" "$*" >&2; exit 1; }
run()  { if [ $DRY = 1 ]; then echo "  [dry-run] $*"; else "$@"; fi; }
ask() { # ask "question" -> 0 for yes (default yes)
  [ $YES = 1 ] && return 0
  printf "%s [Y/n] " "$1"; read -r ans </dev/tty || ans=n
  case "$ans" in [nN]*) return 1 ;; *) return 0 ;; esac
}
pkgs() { grep -v '^#' "$1" | tr '\n' ' '; }                      # package list file -> words
aur_pkgs() { sed -n 's/^# AUR: *//p' "$DOT/packages/arch.txt"; }  # "# AUR: a b c" line

[ "$(id -u)" = 0 ] && die "run as your normal user, not root (it uses sudo/doas itself)"

# ---------- uninstall ----------
if [ $UNINSTALL = 1 ]; then
  for t in hypr waybar wofi swaync wlogout foot fastfetch btop cava yazi starship.toml; do
    set -- "$HOME/.config/$t"; [ -L "$1" ] || continue
    run rm "$1"; echo "removed link: $1"
    b=$(ls -d "$1".bak-* 2>/dev/null | tail -1); [ -n "$b" ] && { run mv "$b" "$1"; echo "restored: $b"; }
  done
  if [ -L "$HOME/.zshrc" ]; then
    run rm "$HOME/.zshrc"; echo "removed link: ~/.zshrc"
    b=$(ls -d "$HOME"/.zshrc.bak-* 2>/dev/null | tail -1); [ -n "$b" ] && { run mv "$b" "$HOME/.zshrc"; echo "restored: $b"; }
  fi
  say "Configs unlinked. Packages, the login screen and ~/.config/hypr/session.env were left as they are."
  exit 0
fi

# ---------- OS selection ----------
case "$(uname)" in
  FreeBSD) DETECTED=freebsd ;;
  Linux)   [ -f /etc/arch-release ] && DETECTED=arch || DETECTED=unknown ;;
  *)       DETECTED=unknown ;;
esac

printf "${M}"
cat <<'BANNER'
  _  _ ___ ___  _  _   __  __  ___ ___ ___ ___
 | \| | __/ _ \| \| | / / / / / __| _ \_ _|   \
 | .` | _| (_) | .` |/ / / / | (_ |   /| || |) |
 |_|\_|___\___/|_|\_/_/ /_/   \___|_|_\___|___/
BANNER
printf "${N}  version %s\n\n" "$VERSION"

if [ $YES = 1 ] || [ $LINKS_ONLY = 1 ]; then
  OS=$DETECTED
else
  echo "Which system are you installing on?"
  echo "  1) Arch Linux"
  echo "  2) FreeBSD"
  case $DETECTED in arch) DEF=1 ;; freebsd) DEF=2 ;; *) DEF= ;; esac
  printf "Choose 1 or 2%s: " "${DEF:+ [detected: $DEF]}"
  read -r choice </dev/tty || choice=
  [ -z "$choice" ] && choice=$DEF
  case "$choice" in 1) OS=arch ;; 2) OS=freebsd ;; *) die "no valid choice" ;; esac
fi
[ "$OS" = unknown ] && die "unsupported system (needs Arch Linux or FreeBSD)"
[ "$OS" = "$DETECTED" ] || die "you chose $OS but this machine looks like $DETECTED — stopping"
SUDO=$(command -v doas || command -v sudo) || die "need sudo or doas"
say "Installing for: $OS   (dotfiles: $DOT)"
[ $DRY = 1 ] && say "dry run — nothing will be changed"

# ---------- 1. packages ----------
install_arch_packages() {
  step "Arch packages (pacman)"
  run $SUDO pacman -S --needed $(pkgs "$DOT/packages/arch.txt")

  AUR=$(aur_pkgs)
  [ -n "$AUR" ] || return 0
  step "AUR packages: $AUR"
  HELPER=$(command -v yay || command -v paru || true)
  if [ -z "$HELPER" ]; then
    ask "No AUR helper found. Build and install yay-bin?" || { say "skipping AUR packages"; return 0; }
    run $SUDO pacman -S --needed base-devel git
    TMP=$(mktemp -d)
    run git clone --depth 1 https://aur.archlinux.org/yay-bin.git "$TMP/yay-bin"
    [ $DRY = 1 ] || (cd "$TMP/yay-bin" && makepkg -si --noconfirm)
    rm -rf "$TMP"; HELPER=yay
  fi
  run $HELPER -S --needed $AUR
}

install_freebsd_packages() {
  step "FreeBSD packages (pkg)"
  run $SUDO pkg install -y $(pkgs "$DOT/packages/freebsd.txt")
}

# ---------- 2. system setup (login screen, services) ----------
setup_arch_system() {
  step "Login screen (ly) and services"
  OTHER=$(systemctl is-enabled display-manager.service >/dev/null 2>&1 &&
          basename "$(readlink -f /etc/systemd/system/display-manager.service)" || true)
  if [ -n "$OTHER" ] && [ "$OTHER" != "ly.service" ]; then
    ask "Another login manager ($OTHER) is enabled. Disable it so ly is used?" &&
      run $SUDO systemctl disable "$OTHER"
  fi
  if systemctl list-unit-files 'ly@.service' >/dev/null 2>&1; then
    run $SUDO systemctl disable getty@tty2.service 2>/dev/null || true
    run $SUDO systemctl enable ly@tty2.service
  else
    run $SUDO systemctl enable ly.service
  fi
  for s in NetworkManager bluetooth; do
    systemctl list-unit-files "$s.service" >/dev/null 2>&1 && run $SUDO systemctl enable "$s.service"
  done
  return 0
}

setup_freebsd_system() {
  step "FreeBSD system setup (services, GPU driver, ly) — system/freebsd/setup.sh"
  say "Timezone: set TZONE=Region/City to skip the menu"
  run $SUDO env TZONE="${TZONE:-}" DISABLE_SLEEP="${DISABLE_SLEEP:-1}" sh "$DOT/system/freebsd/setup.sh" "$(id -un)"
}

# ---------- 3. link configs ----------
link() { # link SRC DEST
  if [ -e "$2" ] && [ ! -L "$2" ]; then run mv "$2" "$2.bak-$STAMP"; echo "backup: $2.bak-$STAMP"; fi
  run ln -sfn "$1" "$2"; echo "linked: $2 -> $1"
}

link_configs() {
  step "Linking configs into ~/.config (existing ones are backed up)"
  run mkdir -p "$HOME/.config" "$HOME/.local/bin" "$HOME/Pictures/Screenshots"
  for d in hypr waybar wofi swaync wlogout foot fastfetch btop cava yazi; do
    link "$DOT/$d" "$HOME/.config/$d"
  done
  link "$DOT/starship/starship.toml" "$HOME/.config/starship.toml"
  link "$DOT/zsh/zshrc" "$HOME/.zshrc"

  # Host-specific env (not tracked by git)
  if [ ! -f "$HOME/.config/hypr/session.env" ] && [ $DRY = 0 ]; then
    cat > "$HOME/.config/hypr/session.env" <<'ENV'
# Host-specific environment for Hyprland (sourced by /usr/local/bin/hyprland-session)
# Multi-GPU: pick the card your monitor is on (ls -l /dev/dri/by-path), e.g.
# export AQ_DRM_DEVICES=/dev/dri/card1
# Steam's UI size on a scaled monitor (match your monitor scale, e.g. 1.5 for 4K):
# export STEAM_FORCE_DESKTOPUI_SCALING=1.5
ENV
    echo "created: ~/.config/hypr/session.env (edit for your machine)"
  fi
}

# ---------- 4. session entry, wallpapers, shell ----------
finish_setup() {
  step "Session entry, wallpapers, NumLock, shell"
  run $SUDO install -m 755 "$DOT/bin/hyprland-session" /usr/local/bin/hyprland-session
  if [ "$OS" = freebsd ]; then SESS=/usr/local/share/wayland-sessions; else SESS=/usr/share/wayland-sessions; fi
  run $SUDO mkdir -p "$SESS"
  run $SUDO install -m 644 "$DOT/session/hyprland-neon.desktop" "$SESS/hyprland-neon.desktop"
  [ -d /usr/local/etc/ly/wayland-sessions ] &&
    run $SUDO install -m 644 "$DOT/session/hyprland-neon.desktop" /usr/local/etc/ly/wayland-sessions/

  # ly login screen: NumLock on at boot (Hyprland keeps it on via input.numlock_by_default)
  for c in /etc/ly/config.ini /usr/local/etc/ly/config.ini; do
    [ -f "$c" ] && run $SUDO sed -i.bak 's/^numlock = false$/numlock = true/' "$c"
  done

  run "$DOT/hypr/scripts/make-wallpapers.sh"   # only creates missing ones

  ZSH=$(command -v zsh || true)
  if [ -n "$ZSH" ] && [ "${SHELL##*/}" != zsh ] && ask "Make zsh your default shell?"; then
    if [ "$OS" = freebsd ]; then run $SUDO chsh -s "$ZSH" "$(id -un)"; else run chsh -s "$ZSH"; fi
  fi
}

# ---------- run ----------
if [ $LINKS_ONLY = 1 ]; then link_configs; exit 0; fi

if [ "$OS" = arch ]; then
  if ask "1/5  Install packages (pacman + AUR)?"; then install_arch_packages; fi
  if ask "2/5  Set up ly login screen and services?"; then setup_arch_system; fi
else
  if ask "1/5  Install packages (pkg)?"; then install_freebsd_packages; fi
  if ask "2/5  Run FreeBSD system setup (needs reboot)?"; then setup_freebsd_system; fi
fi
if ask "3/5  Link configs into ~/.config?"; then link_configs; fi
if ask "4/5  Install session entry, wallpapers, shell?"; then finish_setup; fi
if ask "5/5  Download extra wallpapers (Wallpaper-Bank, ~1 GB)?"; then
  run "$DOT/hypr/scripts/get-wallpaper-bank.sh"
fi

step "Done"
if [ "$OS" = freebsd ]; then
  say "Reboot, then pick 'Hyprland (NEON//GRID)' at the ly login screen."
else
  say "Reboot (or log out), then pick 'Hyprland (NEON//GRID)' at the ly login screen."
fi
say "SUPER + / shows all keybinds. Machine-specific settings: ~/.config/hypr/session.env"
