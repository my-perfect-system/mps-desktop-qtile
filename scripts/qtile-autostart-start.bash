#!/usr/bin/env bash

# Kill old instances
# (Cleaned up: hardcoded SNIPPETS=~/mps/snippets removed)

# Setup X (xrandr) + keyboard — all values from ~/.config/qtile/settings.py
# (the single config spot; see config/qtile/settings.py in this repo).
eval "$(python3 - <<'PYEOF'
import os, shlex, sys
sys.path.insert(0, os.path.expanduser("~/.config/qtile"))
import settings

parts = []
for d in settings.AUTOSTART_DISPLAYS:
    arg = f"--output {d['output']}"
    if d.get("primary"):
        arg += " --primary --auto"
    arg += f" --mode {d['mode']} --pos {d['position']} --scale {d['scale']} --rotate normal"
    parts.append(arg)
print("XRANDR_ARGS=" + shlex.quote(" ".join(parts)))
print("XSET_RATE=" + shlex.quote(settings.AUTOSTART_XSET_RATE))
print("KEYBOARD=" + shlex.quote(settings.AUTOSTART_KEYBOARD))
PYEOF
)"
xrandr $XRANDR_ARGS
xset s off &
xset -dpms &
$XSET_RATE &
setxkbmap $KEYBOARD &

# Systemd user session — activate graphical-session.target so user units
# WantedBy it (mps-trayhub, ...) start with the session; import the X
# display env first (plain qtile sessions do not activate the target).
systemctl --user import-environment DISPLAY XAUTHORITY 2>/dev/null || true
systemctl --user start graphical-session.target 2>/dev/null || true

# dconf settings
dconf load / <~/.config/dconf/config.ini

# Tray apps and daemons
KBDMAPPER=kanata
COMPOSITOR=picom
NETMON=nm-applet
DUNST=dunst
VOLMON=volumeicon
SCRATCHTERM=tilda
SYSMON=gnome-system-monitor
POLKIT=lxpolkit
MAILTRAY=birdtray
ALL="$COMPOSITOR $NETMON $VOLMON $DUNST $SYSMON $POLKIT"
$(sleep 3 && "$COMPOSITOR" --backend xrender) &
"$NETMON" &
"$VOLMON" &
"$DUNST" &
"$KANATA" &
"$SYSMON" "$POLKIT" &
