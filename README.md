# mps-desktop-qtile

qtile window manager configuration of the my-perfect-system (mps) desktop stack — the source of the Jinja2 templates the `odem.desktop.qtile` role renders per user.

## Install

| Method | Description |
|---|---|
| Default | `bootstrap.sh` clones to the system-wide mps repo dir and runs `install.sh` (prerequisites + xsession) |
| Ansible | the `odem.desktop.qtile` role of [odem-desktop](https://github.com/my-perfect-system-ansible/odem-desktop) clones this repo, renders `config/qtile/*.j2` per user, builds upstream qtile into a venv, and deploys the scripts |
| Standalone | clone the repo, then run `./install.sh` inside it |

### Install (Default)

```bash
curl -fsSL https://raw.githubusercontent.com/my-perfect-system/mps-desktop-qtile/main/bootstrap.sh | bash
```

All methods install the system prerequisites best-effort
(`MPS_QTILE_ENABLE_PACKAGES=0` to skip) and the lightdm xsession file
(`MPS_QTILE_ENABLE_XSESSION=0` to skip); one clone per host
(`${MPS_REPO_DIR:-/srv/repo/github/my-perfect-system/mps}`), shared by all users.

**Note:** `config/qtile/*.j2` and `scripts/*.j2` are Ansible templates
(colors, keybinds, displays, scratchpad dropdowns … come from role variables) —
they are rendered by the `odem.desktop.qtile` role from this clone, not copied
raw. Standalone users: upstream qtile is installed from
<https://github.com/qtile/qtile> into a venv by the role.

## Layout

| Path | Content |
|---|---|
| `config/qtile/` | per-user config templates (`config.py`, `colors.py`, `keybinds.py`, `screens.py`, widgets, `.xinitrc`, … — all `.j2`) |
| `etc/qtile.desktop` | lightdm/xsessions entry (deployed system-wide) |
| `scripts/` | helper scripts: `qtile-autostart-stop.bash` (static), `qtile-{startup,reload,restart}.bash.j2` (templates) |