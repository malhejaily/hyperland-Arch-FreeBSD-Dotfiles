#!/bin/sh
# Battery of wireless devices (mouse, keyboard, headset, controller) for waybar.
# Linux: any /sys/class/power_supply entry with scope "Device". Shows the lowest one;
# tooltip lists all. Prints nothing (module hidden) when no device reports a battery.
LOW=101; TIP=""; ICON="󰍽"
for d in /sys/class/power_supply/*; do
  [ "$(cat "$d/scope" 2>/dev/null)" = Device ] || continue
  c=$(cat "$d/capacity" 2>/dev/null) || continue
  [ -n "$c" ] || continue
  name=$(cat "$d/model_name" 2>/dev/null); [ -n "$name" ] || name=${d##*/}
  st=$(cat "$d/status" 2>/dev/null)
  [ "$st" = Charging ] && st=" (charging)" || st=""
  TIP="${TIP}${name}: ${c}%${st}\\n"
  if [ "$c" -lt "$LOW" ]; then
    LOW=$c
    case "$(printf '%s' "$name" | tr 'A-Z' 'a-z')" in
      *keyboard*|*keys*|*mx\ k*) ICON="󰌌" ;;
      *headset*|*head*|*arctis*|*cloud*) ICON="󰋋" ;;
      *controller*|*pad*|*dualsense*|*xbox*) ICON="󰊴" ;;
      *) ICON="󰍽" ;;
    esac
  fi
done
[ "$LOW" = 101 ] && { echo; exit 0; }
CLASS=normal; [ "$LOW" -le 20 ] && CLASS=warning; [ "$LOW" -le 10 ] && CLASS=critical
printf '{"text":"%s  %s%%","tooltip":"Device batteries\\n%s","class":"%s"}\n' "$ICON" "$LOW" "${TIP%\\n}" "$CLASS"
