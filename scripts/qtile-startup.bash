#!/usr/bin/env bash

export DISPLAY=:0

# venv path lives in ~/.config/qtile/settings.py — the single config spot
QTILE_VENV_REL="$(python3 -c 'import os, sys; sys.path.insert(0, os.path.expanduser("~/.config/qtile")); import settings; print(settings.QTILE_VENV_REL)')"
QTILE_PROC="$HOME/$QTILE_VENV_REL/bin/qtile"
sh -c "$QTILE_PROC start > $HOME/.local/share/qtile-startup.log 2>&1"