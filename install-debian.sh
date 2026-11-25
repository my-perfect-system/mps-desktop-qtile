#!/usr/bin/env bash
# Debian/Ubuntu system packages for mps-desktop-qtile. Best-effort, sourced
# from install.sh; can also be run directly.
set -euo pipefail

SUDO=""
[[ ${EUID} -eq 0 ]] || SUDO="sudo"

# Toggles (defaults mirror the odem.desktop.qtile role)
ENABLE_PACKAGES="${MPS_QTILE_ENABLE_PACKAGES:-1}"

if [[ "${ENABLE_PACKAGES}" = 1 ]]; then
    ${SUDO} apt-get install -y python3-psutil python3-pip python-dbus-dev \
        python3-pulsectl git bpytop libpangocairo-1.0-0 \
        lightdm lightdm-gtk-greeter
fi

echo "mps-desktop-qtile Debian packages installed"