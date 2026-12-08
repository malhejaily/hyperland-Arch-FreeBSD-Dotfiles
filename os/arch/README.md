# Arch Linux notes

```sh
git clone https://github.com/malhejaily/hyperland-Arch-FreeBSD-Dotfiles.git ~/dotfiles && cd ~/dotfiles
./install.sh        # choose "Arch Linux": pacman + AUR packages, ly login screen, configs
```

Everything Arch-specific is in this folder (`packages.txt`, `install-packages.sh`, `setup.sh`,
`platform.env`, `bin/`); install.sh links it to `~/.config/neongrid/os`.

Differences from FreeBSD:
* Audio is PipeWire (`pipewire-pulse`) — `pamixer`, `ncpamixer`, waybar's pulseaudio module work unchanged.
* No seatd needed: systemd-logind manages the seat.
* Power menu uses `systemctl reboot/poweroff/suspend` (suspend works if your GPU resumes correctly — re-add a suspend button in `wlogout/layout` if you want it).
* CPU temp is read from `/sys/class/hwmon` (k10temp/coretemp).
* Multi-GPU: set `AQ_DRM_DEVICES` in `~/.config/hypr/session.env` (find cards with `ls -l /dev/dri/by-path`).
