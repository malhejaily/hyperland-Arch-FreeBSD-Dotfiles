#!/bin/sh
# GPU temperature for waybar. Picks the discrete GPU on multi-GPU machines:
# AMD (amdgpu hwmon that reports a "junction" sensor), else NVIDIA (nvidia-smi).
# Bar shows edge temp; tooltip lists every sensor. "plain" arg prints just e.g. 52°C
T=""; TIP=""
if [ "$(uname)" != FreeBSD ]; then
  for h in /sys/class/hwmon/hwmon*; do
    [ "$(cat "$h/name" 2>/dev/null)" = amdgpu ] || continue
    grep -qx junction "$h"/temp*_label 2>/dev/null || continue   # skip iGPU
    for l in "$h"/temp*_label; do
      v=$(( $(cat "${l%_label}_input") / 1000 ))
      TIP="${TIP}$(cat "$l"): ${v}°C\\n"
      [ "$(cat "$l")" = edge ] && T=$v
    done
    break
  done
  if [ -z "$T" ] && command -v nvidia-smi >/dev/null; then
    T=$(nvidia-smi --query-gpu=temperature.gpu --format=csv,noheader,nounits 2>/dev/null | head -1)
    [ -n "$T" ] && TIP="gpu: ${T}°C\\n"
  fi
fi
[ -z "$T" ] && T="--"
[ "$1" = plain ] && { echo "${T}°C"; exit 0; }
CLASS=normal
[ "$T" != "--" ] && { [ "$T" -ge 80 ] && CLASS=warning; [ "$T" -ge 95 ] && CLASS=critical; }
printf '{"text":"󰢮  %s°C","tooltip":"GPU temperature\\n%s","class":"%s"}\n' "$T" "${TIP%\\n}" "$CLASS"
