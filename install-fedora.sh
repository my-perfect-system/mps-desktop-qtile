#!/usr/bin/env bash
# Fedora/RHEL system packages for mps-desktop-qtile. Best-effort, sourced
# from install.sh; can also be run directly.
set -euo pipefail

SUDO=""
[[ ${EUID} -eq 0 ]] || SUDO="sudo"

# Toggles (defaults mirror the odem.desktop.qtile role)
ENABLE_PACKAGES="${MPS_QTILE_ENABLE_PACKAGES:-1}"

if [[ "${ENABLE_PACKAGES}" = 1 ]]; then
    # qtile build dependencies (mirrors the odem.desktop.qtile role's dnf list)
    ${SUDO} dnf install -y python3-devel python3-pip git \
        libxcb-devel xcb-util-keysyms-devel xcb-util-wm-devel \
        libxkbcommon-devel libxkbcommon-x11-devel libXinerama-devel \
        libXft-devel cairo-devel pango-devel libffi-devel \
        lightdm lightdm-gtk-greeter \
        || echo "==> WARN: some qtile build dependencies failed to install"
fi

echo "mps-desktop-qtile Fedora packages installed"