"""All site/user-specific variables for the mps qtile config.

This is the ONE spot to edit — every other module in ~/.config/qtile/ reads
its variables from here (no templating involved). Deployed from
https://github.com/my-perfect-system/mps-desktop-qtile by install.sh or the
odem.desktop.qtile ansible role.
"""

###############################################################################
# autostart (qtile-autostart-start.bash)
###############################################################################
AUTOSTART_KEYBOARD = "de"
AUTOSTART_XSET_RATE = "xset r rate 250 50"

# Displays configured by xrandr at startup — one entry per output.
AUTOSTART_DISPLAYS = [
    {
        "name": "PRIMARY",
        "output": "HDMI-1",
        "mode": "3840x2160",
        "position": "0x0",
        "scale": "1.0x1.0",
        "primary": True,
    },
    {
        "name": "SECONDARY",
        "output": "DP-1",
        "mode": "1920x1080",
        "position": "3840x1080",
        "scale": "1.6x1.6",
        "primary": False,
    },
]

# Screenlayout command (relative to $HOME) for the hive display switcher.
SCREENLAYOUT_HIVE_CMD = ".screenlayout/layout_hive.bash"

###############################################################################
# qtile binary (scripts/qtile-{startup,reload,restart}.bash)
# Path relative to $HOME — the venv the odem.desktop.qtile role builds.
###############################################################################
QTILE_VENV_REL = ".venvs/qtile"

###############################################################################
# scratchpad dropdowns (scratchpad.py + keybinds.py)
# `key` is the function key that toggles the dropdown.
###############################################################################
SCRATCHPAD_DROPDOWNS = [
    {"name": "pavu", "cmd": "pavucontrol", "key": "F4"},
    {"name": "term", "cmd": "kitty bash", "key": "F5"},
    {"name": "calc", "cmd": "galculator", "key": "F6"},
    {"name": "htop", "cmd": "kitty htop", "key": "F7"},
    {"name": "hermes", "cmd": "kitty ssh dev-hermes chat", "key": "F8"},
    {"name": "opencode", "cmd": "kitty ssh dev-oc chat", "key": "F9"},
]

###############################################################################
# wallpapers (globals.py wallpapers dict + keybinds)
# Keys map to the keyboard number row 1-0.
###############################################################################
WALLPAPERS_DIR = "/usr/share/images/desktop/wallpaper"
WALLPAPERS = {
    "1": f"{WALLPAPERS_DIR}/wormhole.jpg",
    "2": f"{WALLPAPERS_DIR}/moon.jpg",
    "3": f"{WALLPAPERS_DIR}/mountains.jpg",
    "4": f"{WALLPAPERS_DIR}/zwielicht.jpg",
    "5": f"{WALLPAPERS_DIR}/mainframe.jpg",
    "6": f"{WALLPAPERS_DIR}/backyard.jpg",
    "7": f"{WALLPAPERS_DIR}/mobile.jpg",
    "8": f"{WALLPAPERS_DIR}/xp.jpg",
    "9": f"{WALLPAPERS_DIR}/guitar.jpg",
    "0": f"{WALLPAPERS_DIR}/vorschlag.jpg",
}

###############################################################################
# VPN / FortiClient widget (widget_forticlient.py, screens.py)
###############################################################################
VPN_ADMIN_HOST = "bks-adm"
VPN_PUB_HOST = "pub-all"

###############################################################################
# kanata state file (widget_kanata.py, screens.py)
# Must match the kanata role's/service's state path.
###############################################################################
KANATA_STATE_PATH = "/tmp/kanata.state"