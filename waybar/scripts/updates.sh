#!/bin/sh
# Pending updates for waybar — Arch (pacman + AUR + Flatpak) / FreeBSD (pkg + Flatpak)
#   updates.sh           JSON for waybar (checks every 30 min, right-click = check now)
#   updates.sh upgrade   run the upgrade in a terminal (waybar left-click)
# Sends a notification when new updates appear. Needs pacman-contrib (checkupdates) on Arch.
OS=$(uname)
STATE="${XDG_CACHE_HOME:-$HOME/.cache}/neongrid/updates.count"
refresh_bar() { pkill -RTMIN+8 waybar 2>/dev/null; }

if [ "$1" = upgrade ]; then
  printf '\033[1;35m==> NEON//GRID system update\033[0m\n\n'
  if [ "$OS" = FreeBSD ]; then
    doas pkg upgrade
  elif command -v yay >/dev/null; then yay -Syu
  elif command -v paru >/dev/null; then paru -Syu
  else sudo pacman -Syu
  fi
  if command -v flatpak >/dev/null; then printf '\n\033[1;35m==> Flatpak\033[0m\n'; flatpak update; fi
  refresh_bar
  printf '\n\033[1;36mDone — press Enter to close.\033[0m'; read -r _
  exit 0
fi

count() { printf '%s\n' "$1" | grep -c . ; }

# Repo updates (retry a few times: at login the network may not be up yet)
ERR=0
for try in 1 2 3 4; do
  if [ "$OS" = FreeBSD ]; then
    REPO=$(pkg version -URql '<' 2>/dev/null); RC=$?          # uses the last fetched catalogue
  else
    REPO=$(timeout 90 checkupdates 2>/dev/null); RC=$?        # 0 = updates, 2 = none, other = error
    [ $RC = 2 ] && RC=0
  fi
  [ $RC = 0 ] && break
  [ $try = 4 ] && ERR=1 || sleep 30
done
AUR=""; [ "$OS" != FreeBSD ] && command -v yay >/dev/null && AUR=$(timeout 60 yay -Qua 2>/dev/null)
FLAT=""; command -v flatpak >/dev/null &&
  FLAT=$(timeout 60 flatpak remote-ls --updates --columns=application 2>/dev/null)

R=$(count "$REPO"); A=$(count "$AUR"); F=$(count "$FLAT"); N=$((R + A + F))

# Notify only when the number goes up
mkdir -p "$(dirname "$STATE")"
OLD=$(cat "$STATE" 2>/dev/null || echo 0)
if [ $ERR = 0 ]; then
  echo "$N" > "$STATE"
  [ "$N" -gt "$OLD" ] && notify-send -a "Updates" -i system-software-update \
    "$N update$( [ "$N" = 1 ] || echo s) available" "Click the 󰚰 icon in the bar to update." 2>/dev/null
fi

# Tooltip (Pango markup: escape & < >), max 20 package lines
esc() { sed -e 's/ -> / → /' -e 's/&/\&amp;/g' -e 's/</\&lt;/g' -e 's/>/\&gt;/g' -e 's/"/\\"/g'; }
if [ "$OS" = FreeBSD ]; then SRC="pkg: $R"; else SRC="Arch repos: $R   AUR: $A"; fi
LIST=$(printf '%s\n%s\n%s\n' "$REPO" "$AUR" "$FLAT" | grep . | head -20 | esc | awk '{printf "%s\\n", $0}')
[ "$N" -gt 20 ] && LIST="${LIST}… and $((N - 20)) more\\n"

if [ $ERR = 1 ]; then
  TEXT="󰚰 ?"; CLASS=error; TIP="Couldn't check for updates (offline?)\\nRight-click to try again"
elif [ "$N" = 0 ]; then
  TEXT="󰄬"; CLASS=updated; TIP="System is up to date\\n$SRC   Flatpak: $F\\n\\nRight-click: check again"
else
  TEXT="󰚰 $N"; CLASS=pending
  TIP="<b>$N updates available</b>\\n$SRC   Flatpak: $F\\n\\n${LIST}\\nClick: update now   Right-click: check again"
fi
printf '{"text":"%s","tooltip":"%s","class":"%s"}\n' "$TEXT" "$TIP" "$CLASS"
