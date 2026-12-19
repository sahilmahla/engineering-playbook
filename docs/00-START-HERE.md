# Start Here — AI Engineering OS Manual

Welcome to the complete operating manual for your zero-spend, multi-project AI Engineering OS on Omarchy Linux.

## What this system is

- **Herdr** manages where work happens (workspaces, tabs, panes, worktree-backed checkouts).
- **Coding agents** (OpenCode, Antigravity CLI, or optional Gemini CLI) do scoped work using free cloud inference only.
- **Git worktrees** isolate parallel work so agents never overwrite each other.
- **GitHub** is the source of truth (private repos, Issues, Milestones, PRs, Actions CI).
- **This repository (`engineering-playbook`)** defines rules, skills, templates, scripts, and guides reused across every project.
- **You** remain the decision-maker: approving plans, merges, secrets, and production deployments.

## Reading order

| Doc | Phase | What you learn |
|---|---|---|
| [01-WORKSTATION-AUDIT.md](01-WORKSTATION-AUDIT.md) | 1–2 | Verified state of your laptop, tools, versions, Git, GitHub, and Herdr keybindings |
| [02-PHASES-STATUS.md](02-PHASES-STATUS.md) | 1–11 | Exact status of every phase: done, templated, deferred, or needs your manual login |
| [03-GITHUB-WORKFLOW.md](03-GITHUB-WORKFLOW.md) | 4 | Issues, Milestones, Projects, PRs, labels, and the GitHub Free private-repo protection note |
| [04-HERDR-WORKFLOW.md](04-HERDR-WORKFLOW.md) | 5 | Your actual Herdr keybindings, workspace vs worktree, 8 GB vs 24 GB RAM rules, resume protocol |
| [05-TOOLCHAINS-GUIDE.md](05-TOOLCHAINS-GUIDE.md) | 6 | Go, Python (`uv` + `ruff`), Node/web, Docker safety, `playwright-cli`, Bruno, ShellCheck |
| [06-SECURITY-AND-SECRETS.md](06-SECURITY-AND-SECRETS.md) | 7 | Layered secrets, Gitleaks, pre-commit hook, Dependabot, Trivy, OIDC, AI data rules |
| [07-CICD-AND-OPENTOFU.md](07-CICD-AND-OPENTOFU.md) | 8 | GitHub Actions pipeline, staging vs production gates, OpenTofu safety & remote state |
| [08-CLOUD-DEPLOYMENT.md](08-CLOUD-DEPLOYMENT.md) | 9 | Cloudflare Pages/Workers + Supabase starter stack, free-tier gotchas, launch checklist |
| [09-OPERATIONS-BACKUPS.md](09-OPERATIONS-BACKUPS.md) | 10 | Monitoring, Sentry, logs, Restic encrypted backups + restore drill, runbooks & incidents |
| [10-COST-AND-GOVERNANCE.md](10-COST-AND-GOVERNANCE.md) | 11 | Zero-spend hard rules, resource register, portfolio layout, what NOT to build |
| [11-FIRST-PROJECT-PLAYBOOK.md](11-FIRST-PROJECT-PLAYBOOK.md) | Start! | Step-by-step commands to launch Project #1 from zero to staging |

## Quick health check

Run anytime:

```bash
~/Developer/shared/scripts/os-status.sh
```

## Start your first project in 4 commands

```bash
~/Developer/shared/scripts/new-project.sh my-first-project --template project
cd ~/Developer/projects/my-first-project
# Review AGENTS.md, README.md, and .github/workflows/ci.yml, then open in Herdr:
~/Developer/shared/scripts/herdr-project.sh my-first-project
```

See [11-FIRST-PROJECT-PLAYBOOK.md](11-FIRST-PROJECT-PLAYBOOK.md) for the full walkthrough.
