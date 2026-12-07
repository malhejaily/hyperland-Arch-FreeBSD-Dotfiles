#!/bin/sh
# Network: interface, IP, live down/up rate. Portable FreeBSD/Linux.
STATE="${XDG_RUNTIME_DIR:-/tmp}/waybar-net-$(id -u)"
if [ "$(uname)" = FreeBSD ]; then
  IF=$(route -n get default 2>/dev/null | awk '/interface:/{print $2}')
  [ -n "$IF" ] && set -- $(netstat -ibn -I "$IF" | awk 'NR==2{print $8, $11}') && RX=$1 TX=$2
  IP=$(ifconfig "$IF" 2>/dev/null | awk '/inet /{print $2; exit}')
  SSID=$(ifconfig "$IF" 2>/dev/null | awk '/ssid/{print $2; exit}')
else
  IF=$(ip route 2>/dev/null | awk '/^default/{print $5; exit}')
  [ -n "$IF" ] && RX=$(cat /sys/class/net/$IF/statistics/rx_bytes) TX=$(cat /sys/class/net/$IF/statistics/tx_bytes)
  IP=$(ip -4 addr show "$IF" 2>/dev/null | awk '/inet /{sub("/.*","",$2); print $2; exit}')
  SSID=$(command -v iwgetid >/dev/null && iwgetid -r 2>/dev/null)
  [ -z "$SSID" ] && command -v nmcli >/dev/null && SSID=$(nmcli -t -f active,ssid dev wifi 2>/dev/null | awk -F: '$1=="yes"{print $2; exit}')
fi
[ -z "$IF" ] && { echo '{"text":"󰤭  offline","class":"offline","tooltip":"No default route"}'; exit 0; }

NOW=$(date +%s)
if [ -f "$STATE" ]; then read -r PT PRX PTX < "$STATE"; else PT=$NOW PRX=$RX PTX=$TX; fi
echo "$NOW $RX $TX" > "$STATE"
DT=$((NOW - PT)); [ $DT -le 0 ] && DT=1
# Fixed width: always 4 characters (e.g. "  0B", " 87K", "999K", "1.4M", " 12M", "1.1G") so the
# chip never changes size and doesn't push the other modules around
hr() { awk -v b="$1" 'BEGIN{
  if (b < 1000)            printf "%3dB", b
  else if (b < 1000*1024)  printf "%3dK", (b < 1024 ? 1 : b/1024)
  else if (b < 9.95*1048576)  printf "%.1fM", b/1048576
  else if (b < 1000*1048576)  printf "%3dM", b/1048576
  else                     printf "%.1fG", b/1073741824 }'; }
DN=$(hr $(( (RX - PRX) / DT ))); UP=$(hr $(( (TX - PTX) / DT )))

case "$IF" in wlan*|wl*) ICON="󰖩" ;; *) ICON="󰈀" ;; esac
printf '{"text":"%s  %s 󰁅 %s 󰁝","tooltip":"%s %s\\nIP %s","class":"online"}\n' \
  "$ICON" "$DN" "$UP" "$IF" "${SSID:+($SSID)}" "$IP"
