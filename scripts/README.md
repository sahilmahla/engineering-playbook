# Scripts

Reusable helper scripts for the AI Engineering OS. They are versioned here and symlinked into `~/Developer/shared/scripts/`.

| Script | Purpose |
|---|---|
| `new-project.sh` | Scaffold a new project in `~/Developer/projects/` from `templates/` and install the pre-commit hook |
| `herdr-project.sh` | Create or focus a project's Herdr workspace (`lead` + `dev` by default; `--full` for 5 tabs) |
| `wt-new.sh` | Create an isolated Git worktree (uses `herdr worktree create` when inside Herdr) |
| `security-scan.sh` | Run tracked-file check, Gitleaks, ShellCheck, and optional Trivy |
| `install-git-hooks.sh` | Install a local `pre-commit` hook blocking `.env`, keys, `.tfstate`, and secrets |
| `os-status.sh` | Read-only workstation health check |
| `backup-local.sh.example` | Restic encrypted backup template (dry-run by default) |

All `.sh` scripts are checked with `shellcheck` locally and in CI.
