#!/usr/bin/env bash

export DISPLAY=:0

# Resolve the session user's home — survives `sudo` (SUDO_USER), so the
# settings import and the venv path stay correct when run as root.
TARGET_USER="${SUDO_USER:-${USER:-$(id -un)}}"
TARGET_HOME="$(getent passwd "$TARGET_USER" | cut -d: -f6)"

# venv path lives in ~/.config/qtile/settings.py — the single config spot
QTILE_VENV_REL="$(TARGET_HOME="$TARGET_HOME" python3 -c 'import os, sys; sys.path.insert(0, os.path.join(os.environ["TARGET_HOME"], ".config", "qtile")); import settings; print(settings.QTILE_VENV_REL)')"
QTILE_PROC="$TARGET_HOME/$QTILE_VENV_REL/bin/qtile"
sh -c "$QTILE_PROC start > $TARGET_HOME/.local/share/qtile-startup.log 2>&1"