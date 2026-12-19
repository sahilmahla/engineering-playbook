# Workstation Audit

Snapshot verified directly on this machine (`2026-12-19`).

## Hardware & OS

| Item | Verified value | Notes |
|---|---|---|
| OS / Kernel | Omarchy Linux (`7.3.6-11-omarchy x86_64`) | Hostname `archy` |
| RAM | `7.1 GiB` total (`7.1 GiB` swap) | Upgrade to 24 GB planned (8 + 16 GB; check laptop slot/speed compatibility first) |
| Disk (`/home`) | `475G` total, `89G` used, **`386G` free** (19% used) | Plenty of space (recommended min: 30–40 GB) |

## Installed tools

| Tool | Version / Path | Status | Managed by |
|---|---|---|---|
| `git` | `/usr/bin/git` | Installed | pacman |
| `gh` | `/usr/bin/gh` | Authenticated (`sahilmahla`, SSH) | pacman |
| `lazygit` | `0.67.0` | Installed | pacman |
| `mise` | `2026.12.0` | Installed | pacman |
| `go` | `go1.27.4` (`GOPATH=~/go`) | Installed | mise |
| `python` / `python3` | `3.15.2` | Installed | mise |
| `uv` | `0.9.26` | Installed | `~/.local/bin/uv` |
| `ruff` | `0.17.8` | Installed (added in this setup) | `uv tool` (`~/.local/bin/ruff`) |
| `node` / `npm` | `v26.14.0` / `11.21.3` | Installed | mise |
| `gitleaks` | `8.30.1` | Installed (added in this setup) | mise |
| `shellcheck` | `0.12.0` | Installed (added in this setup) | mise |
| `opentofu` (`tofu`) | `1.13.12` | Installed (added in this setup) | mise |
| `docker` / `docker-compose` | `29.10.1` / `5.8.1` | Installed, `disabled` & `inactive` | pacman (kept off to save RAM) |
| `nvim` | `v0.12.6` | Installed | pacman |
| `code` | `1.149.0` | Installed | pacman |
| `herdr` | `0.9.5` | Installed | pacman |
| `opencode` | `v2.4.5` | Installed; Herdr integration `current (v13)` | pacman |
| `playwright-cli` | `~/.local/bin/playwright-cli` | Installed (with `/usr/bin/chromium`) | Omarchy |
| `jq`, `rg`, `fd`, `fzf` | `/usr/bin/*` | Installed | pacman |

## Intentionally not installed yet (add only when needed)

| Tool | Why deferred | Install command when needed |
|---|---|---|
| `gemini` (Gemini CLI) | Requires interactive Google sign-in; `opencode` is already set up with Herdr | `npm install -g @google/gemini-cli` then run `gemini` and choose Sign in with Google |
| `golangci-lint` | Add when starting a Go project | `mise use -g golangci-lint` or `sudo pacman -S --needed golangci-lint` |
| `trivy` | Downloads a large vulnerability DB; add before container/production releases | `mise use -g trivy` or `sudo pacman -S --needed trivy` |
| `restic` | Add when you pick an encrypted backup target | `mise use -g restic` or `sudo pacman -S --needed restic` |
| `direnv` | Optional convenience | `sudo pacman -S --needed direnv` |
| `bruno` | Optional API client GUI | Install when building/testing REST APIs |

## Git & GitHub findings

- **User:** `Sahil Mahla <sahilmahla1697@gmail.com>`
- **GitHub CLI:** logged in as `sahilmahla` via keyring, SSH protocol, scopes `gist`, `read:org`, `repo`.
- **SSH test:** `ssh -T git@github.com` succeeded.
- **Playbook repo:** `git@github.com:sahilmahla/engineering-playbook.git` (**private**).
- **Important note on global Git defaults:**
  - `init.defaultbranch=master` is currently set globally (our `new-project.sh` explicitly uses `git init -b main` so new projects use `main`). If you want `main` globally too, run `git config --global init.defaultBranch main`.
  - `pull.rebase=true` is currently set globally (that is clean and common; left untouched to respect your existing preference).
- **Important note on GitHub branch protection:**
  - Checking `repos/sahilmahla/engineering-playbook/branches/main/protection` returned **HTTP 403**: *"Upgrade to GitHub Pro or make this repository public to enable this feature."*
  - Because private repos on GitHub Free cannot enable server-side branch protection, this OS uses local `pre-commit` hooks (`install-git-hooks.sh`), GitHub Actions CI, PR templates, and disciplined human review instead.

## Herdr findings

- **Config path:** `~/.config/herdr/config.toml` (Omarchy tmux-style configuration — **NOT** the generic `Ctrl+B q` defaults!).
- **Prefix:** `ctrl+space` (detach is `ctrl+space` then `d`).
- **Installed agent integration:** `opencode: current (v13)`.
- **Installed Herdr skill:** `~/.agents/skills/herdr`.
- **Other agents note:** `antigravity-cli` integration exists in `herdr integration list` if you ever want status reporting inside Herdr panes (`herdr integration install antigravity-cli`).
