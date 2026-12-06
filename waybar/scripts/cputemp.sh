#!/bin/sh
# CPU temperature, portable. "plain" arg prints just e.g. 48°C
T=""
if [ "$(uname)" = FreeBSD ]; then
  T=$(sysctl -n dev.cpu.0.temperature 2>/dev/null | tr -d 'C' | cut -d. -f1)
else
  for h in /sys/class/hwmon/hwmon*; do
    case "$(cat "$h/name" 2>/dev/null)" in k10temp|coretemp|zenpower|cpu_thermal)
      T=$(( $(cat "$h/temp1_input") / 1000 )); break ;; esac
  done
fi
[ -z "$T" ] && T="--"
[ "$1" = plain ] && { echo "${T}°C"; exit 0; }
CLASS=normal
[ "$T" != "--" ] && { [ "$T" -ge 70 ] && CLASS=warning; [ "$T" -ge 85 ] && CLASS=critical; }
printf '{"text":"  %s°C","tooltip":"CPU temperature","class":"%s"}\n' "$T" "$CLASS"
