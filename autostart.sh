#!/bin/bash
# Autostart for AwesomeWM on Fedora.
# Started by rc.lua on every (re)start of awesome; each program only
# starts when it is not running yet.

# run <pattern> <command...>: start <command> unless a process matches <pattern>
run() {
  local pattern="$1"; shift
  pgrep -u "$USER" -f "$pattern" > /dev/null || "$@" &
}

# Monitors (uncomment and adjust when using an external screen; arandr can generate this)
#xrandr --output HDMI-1 --mode 1920x1080 --pos 1920x0 --output eDP-1 --primary --mode 1920x1080 --pos 0x0

# Compositor
run "picom.*awesome/picom.conf" picom --config "$HOME/.config/awesome/picom.conf"

# System tray & desktop services
run "nm-applet"                               nm-applet
run "xfce4-power-manager"                     xfce4-power-manager
run "polkit-mate-authentication-agent-1"      /usr/libexec/polkit-mate-authentication-agent-1
run "numlockx"                                numlockx on
run "unclutter"                               unclutter --timeout 3

# Sync (Flatpak apps)
run "SyncThingy"                              flatpak run com.github.zocker_160.SyncThingy
run "nextcloud"                               flatpak run com.nextcloud.desktopclient.nextcloud --background
