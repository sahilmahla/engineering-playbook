# Phase 6 — Development Toolchains Guide

Standardized commands for Go, Python, web, containers, and shell scripting on this workstation.

## Runtime manager (`mise`)

Omarchy uses `mise` for language runtimes (`~/.config/mise/config.toml`). Currently managed:
- `go@1.27.4`
- `node@26.14.0`
- `python@3.15.2`
- `gitleaks@8.30.1`
- `shellcheck@0.12.0`
- `opentofu@1.13.12`

Pin versions per-project with a `mise.toml` or `.tool-versions` when reproducibility matters.

## Go (`go1.27.4`)

`GOPATH` is `/home/sahilmahla/go` and `GOMODCACHE` is `/home/sahilmahla/go/pkg/mod`.

```bash
go mod init github.com/sahilmahla/<project>
go mod tidy
gofmt -w .
go vet ./...
go test -race ./...
go build ./...
```

Optional linter when starting a Go project:

```bash
mise use -g golangci-lint
golangci-lint run
```

## Python (`uv 0.9.26`, `python 3.15.2`, `ruff 0.17.8`)

Never install project dependencies globally — use `uv`.

```bash
uv init
uv add pytest --dev
uv sync
uv run ruff format .
uv run ruff check .
uv run pytest
```

## Web development (`node v26.14.0`, `npm 11.21.3`)

Do not install frameworks globally. Install dependencies inside each project.

```bash
npm ci           # reproducible install (in CI / existing repos)
npm run lint --if-present
npm test --if-present
npm run build --if-present
```

## Shell scripts (`shellcheck 0.12.0`)

```bash
bash -n script.sh
shellcheck script.sh
```

## Containers & local databases (Docker `29.10.1` / Compose `5.8.1`)

- Docker is currently **`disabled` and `inactive`** intentionally (saves RAM on 8 GB).
- **Security warning:** Do **not** add your user to the `docker` group automatically — Omarchy warns that membership grants effective root-level control of the machine. Prefer `sudo docker`.
- Start only when a project genuinely needs local Postgres/Redis:

```bash
sudo systemctl start docker
sudo docker compose -f compose.yml up -d
# When finished:
sudo docker compose -f compose.yml down
sudo systemctl stop docker
```

## API & browser testing

- **Browser E2E / smoke tests:** `playwright-cli` and `chromium` are already installed!
- **API collections:** Use `curl` / `jq` scripts initially; install Bruno when a project has a larger REST API.
- **Rule of thumb:** Use the lightest test that proves the behavior (unit -> integration -> E2E -> post-deploy smoke test).

## Editors

- **Neovim (`v0.12.6`)**: fast terminal editing inside Herdr panes.
- **VS Code (`1.149.0`)**: visual debugging, multi-file refactors, extensions.
- **Lazygit (`0.67.0`)**: staging, diffs, branch/worktree navigation.
- Both editors honor `.editorconfig` (included in both templates).
