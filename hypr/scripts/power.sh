#!/bin/sh
# power.sh lock|logout|suspend|reboot|shutdown — portable FreeBSD (doas) / Linux (systemd)
OS=$(uname)
case "$1" in
  lock)     pidof hyprlock || hyprlock ;;
  logout)   hyprctl dispatch 'hl.dsp.exit()' ;;
  suspend)  notify-send "Suspend disabled" "Sleep is turned off on this machine" ;;
  reboot)   if [ "$OS" = FreeBSD ]; then doas shutdown -r now; else systemctl reboot; fi ;;
  shutdown) if [ "$OS" = FreeBSD ]; then doas shutdown -p now; else systemctl poweroff; fi ;;
esac
