# Implementation Phases Status

Honest tracker for all 11 phases of the AI Engineering OS plan.

| Phase | Name | Status | What is done | What still needs you / a real project |
|---|---|---|---|---|
| 1 | Workstation foundation | **Done** | OS/RAM/disk audited, tools inventoried, Git & GitHub SSH verified, `~/Developer` layout created, private `engineering-playbook` repo live, Herdr & editors verified | Optional: switch global `init.defaultbranch` to `main` if desired; hardware RAM upgrade when ready |
| 2 | Free AI coding agents | **Done (OpenCode)** / Optional Gemini | `opencode v2.4.5` installed with Herdr integration `v13`; `~/.agents/skills/herdr` installed | Optional: install `@google/gemini-cli` and sign in with Google if you want Gemini CLI as a second interface |
| 3 | Engineering intelligence | **Done** | Master `AGENTS.md`, policies, 14 `skills/*/SKILL.md`, `templates/project-template/`, `templates/service-template/`, project-level `AGENTS.md` template | Test skill discovery with your chosen agent on Project #1 and refine skills from real work |
| 4 | GitHub project management | **Templates ready** | PR template, Issue YAML forms (`feature`, `bug`, `task`), `dependabot.yml`, `new-project.sh`, workflow docs (`03-GITHUB-WORKFLOW.md`) | Create your first project repo, Issues, Milestones, and GitHub Projects board. Note: server-side branch protection requires GitHub Pro on private repos |
| 5 | Herdr Tech Lead workflow | **Ready** | `herdr-project.sh`, `wt-new.sh`, Omarchy-specific keybinding reference & handoff protocol (`04-HERDR-WORKFLOW.md`) | Practice creating one project workspace + isolated worktree on Project #1 |
| 6 | Development toolchains | **Ready** | Go `1.27.4`, Python `3.15.2` + `uv` + `ruff`, Node `26.14.0`, `shellcheck`, Docker (disabled/inactive), `playwright-cli` verified; guide in `05-TOOLCHAINS-GUIDE.md` | Install `golangci-lint` or Bruno when a project needs them; start Docker only per-project |
| 7 | Security & secrets | **Local tooling live** | `gitleaks 8.30.1` installed, `.gitleaks.toml`, `security-scan.sh`, `install-git-hooks.sh` (installed on playbook), Dependabot template, guide in `06-SECURITY-AND-SECRETS.md` | Optional: install `trivy` before container/prod releases; add Infisical only if multi-project secret sharing outgrows GitHub Env Secrets |
| 8 | CI/CD & OpenTofu | **Ready & validated** | `opentofu 1.13.12` installed; `infrastructure/` starter validated with `tofu validate`; multi-stack `ci.yml` + `deploy-cloudflare.yml.example`; guide in `07-CICD-AND-OPENTOFU.md` | Uncomment matching stack jobs in each project's `ci.yml`; configure remote state backend only when a real cloud resource exists |
| 9 | First cloud deployment | **Documented & templated** | Cloudflare Pages/Workers + Supabase architecture, staging/prod workflow example, live-limit recheck checklist (`08-CLOUD-DEPLOYMENT.md`) | Requires creating free accounts & scoped tokens for Project #1 (no accounts or deployments fabricated here) |
| 10 | Monitoring, backups & ops | **Documented & templated** | `RUNBOOK.md`, `INCIDENTS.md`, `backup-local.sh.example` (Restic dry-run safe), restore drill & monitoring guide (`09-OPERATIONS-BACKUPS.md`) | Install `restic` and pick a real encrypted backup destination; attach Sentry/uptime monitor once Project #1 has a staging URL |
| 11 | Cost control & governance | **Documented & templated** | `RESOURCE-REGISTER.md` template, zero-spend rules, portfolio layout, anti-patterns table (`10-COST-AND-GOVERNANCE.md`) | Review free-tier limits before every project launch and periodically after launch |

## Filesystem layout

```text
~/Developer/
├── engineering-playbook/   # Private Git repo: rules, policies, 14 skills, templates, scripts, docs
│   ├── AGENTS.md
│   ├── *-POLICY.md, PRINCIPLES.md, AI-PROVIDERS.md, CLOUD-CATALOG.md
│   ├── docs/               # 00-START-HERE.md .. 11-FIRST-PROJECT-PLAYBOOK.md
│   ├── scripts/            # Source-controlled helper scripts
│   ├── skills/             # 14 reusable SKILL.md procedures
│   └── templates/          # project-template/ & service-template/
├── projects/               # Your real applications (each its own Git repo)
├── platform/               # Shared infrastructure only when genuinely multi-project
├── experiments/            # Throwaway prototypes & synthetic tests
└── shared/
    └── scripts/            # Symlinks to engineering-playbook/scripts/*
```
