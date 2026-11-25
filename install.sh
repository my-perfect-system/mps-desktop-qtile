#!/usr/bin/env bash
# Install qtile system prerequisites + the xsession desktop file.
# Idempotent. OS-specific packages live in install-debian.sh / install-fedora.sh
# and are installed best-effort first.
#
# NOTE: config/qtile and scripts/*.j2 are Ansible Jinja2 templates rendered by
# the odem.desktop.qtile role from this clone (they need role variables); this
# script does NOT deploy them. Standalone qtile installs build upstream qtile
# yourself (see README).
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

SUDO=""
[[ ${EUID} -eq 0 ]] || SUDO="sudo"

#--- Distro detection -----------------------------------------------------------
detect_distro() {
    local id
    id="$(grep -sE '^ID=' /etc/os-release | head -1 | cut -d= -f2 | tr -d '\"')"
    case "${id}" in
        debian|ubuntu) echo "debian" ;;
        fedora|rhel)   echo "fedora" ;;
        *)
            if command -v apt-get >/dev/null 2>&1; then echo "debian"
            elif command -v dnf >/dev/null 2>&1; then echo "fedora"
            else echo "none"; fi ;;
    esac
}

#--- System: distro packages (best-effort) --------------------------------------
case "$(detect_distro)" in
    debian) "${SRC}/install-debian.sh" || echo "==> WARN: install-debian.sh failed; continuing" ;;
    fedora)  "${SRC}/install-fedora.sh" || echo "==> WARN: install-fedora.sh failed; continuing" ;;
    *)       echo "==> Unsupported distro — skipping system packages" ;;
esac

#--- System-wide: xsession desktop file (toggle mirrors the role) ---------------
ENABLE_XSESSION="${MPS_QTILE_ENABLE_XSESSION:-1}"
if [[ "${ENABLE_XSESSION}" = 1 ]]; then
    ${SUDO} install -d -m 0755 /usr/share/xsessions
    ${SUDO} install -m 0644 "${SRC}/etc/qtile.desktop" /usr/share/xsessions/
fi

echo "mps-desktop-qtile prerequisites installed."
echo "Config templates (config/qtile/*.j2) are rendered by the odem.desktop.qtile ansible role."