#!/usr/bin/env bash
# Install qtile system prerequisites + deploy the per-user config.
# Idempotent. OS-specific packages live in install-debian.sh / install-fedora.sh
# and are installed best-effort first.
#
# Plain files, no templating: all site/user-specific values live in
# config/qtile/settings.py (the single config spot); the shell scripts read
# it at runtime. Upstream qtile itself is NOT installed here — build it from
# https://github.com/qtile/qtile into a venv (see README; the
# odem.desktop.qtile role automates that part).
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

#--- Per-user: qtile config + scripts --------------------------------------------
# config/qtile/ mirrors ~/.config/qtile/, home/ mirrors ~/, scripts/ → ~/.local/bin
XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-${HOME}/.config}"
install -d -m 0700 "${XDG_CONFIG_HOME}/qtile" "${HOME}/.local/bin"
install -m 0644 "${SRC}"/config/qtile/*.py "${XDG_CONFIG_HOME}/qtile/"
install -m 0700 "${SRC}/home/.xinitrc" "${HOME}/.xinitrc"
install -m 0700 "${SRC}/home/.xsessionrc" "${HOME}/.xsessionrc"
install -m 0700 "${SRC}"/scripts/*.bash "${HOME}/.local/bin/"

echo "mps-desktop-qtile prerequisites + per-user config installed."
echo "Upstream qtile: build https://github.com/qtile/qtile into ~/.venvs/qtile (or use the odem.desktop.qtile role)."