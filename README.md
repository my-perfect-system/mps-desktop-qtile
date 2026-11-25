# mps-desktop-qtile

qtile window manager configuration of the my-perfect-system (mps) desktop
stack — plain Python files, no templating, deployed per user.

## Install

| Method | Description |
|---|---|
| Default | `bootstrap.sh` clones to the system-wide mps repo dir and runs `install.sh` (prerequisites + xsession + per-user config) |
| Ansible | the `odem.desktop.qtile` role of [odem-desktop](https://github.com/my-perfect-system-ansible/odem-desktop) clones this repo, builds upstream qtile into a per-user venv, and deploys config + scripts |
| Standalone | clone the repo, then run `./install.sh` inside it |

### Install (Default)

```bash
curl -fsSL https://raw.githubusercontent.com/my-perfect-system/mps-desktop-qtile/main/bootstrap.sh | bash
```

All methods install the system prerequisites best-effort
(`MPS_QTILE_ENABLE_PACKAGES=0` to skip), the lightdm xsession file
(`MPS_QTILE_ENABLE_XSESSION=0` to skip), and the per-user config
(`~/.config/qtile/`, `~/.xinitrc`, `~/.xsessionrc`, `~/.local/bin/`
scripts); one clone per host
(`${MPS_REPO_DIR:-/srv/repo/github/my-perfect-system/mps}`), shared by all
users.

## Configuration — one spot

All site/user-specific values live in **`config/qtile/settings.py`**:
wallpapers, scratchpad dropdowns + toggle keys, VPN hosts, kanata state
path, autostart displays/keyboard/xset rate, screenlayout command, and the
qtile venv path. Every config module imports from it; `scripts/*.bash` read
it at runtime from `~/.config/qtile/settings.py`. Edit that file — nothing
else.

Upstream qtile itself is not shipped here: build
<https://github.com/qtile/qtile> into a venv (`QTILE_VENV_REL`, default
`~/.venvs/qtile`) — the ansible role does this automatically.

## Layout

| Path | Content |
|---|---|
| `config/qtile/` | per-user qtile config modules (`config.py`, `settings.py`, `keybinds.py`, `screens.py`, widgets, …) → `~/.config/qtile/` |
| `home/` | HOME dotfiles (`.xinitrc`, `.xsessionrc`) → `~/` |
| `etc/qtile.desktop` | lightdm/xsessions entry (deployed system-wide) |
| `scripts/` | helper scripts: `qtile-autostart-{start,stop}.bash`, `qtile-{startup,reload,restart}.bash` → `~/.local/bin/` (the role puts startup/reload/restart in `/usr/local/bin`) |