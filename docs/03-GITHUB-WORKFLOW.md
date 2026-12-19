# Phase 4 — GitHub Project Management Workflow

GitHub is the single source of truth for code, tasks, reviews, CI, and releases. Do **not** add Jira, Linear, or Notion until GitHub genuinely stops fitting.

## What maps where

| GitHub feature | Purpose |
|---|---|
| Repository | Code, `AGENTS.md`, `docs/`, CI workflows (default: **private**) |
| Issues | One issue per feature, bug, or technical task (forms in `.github/ISSUE_TEMPLATE/`) |
| Milestones | Release groups (e.g., `v0.1.0 — MVP`, `v0.2.0 — Hardening`) |
| Projects (v2) | Optional Kanban board across one repo or all your repos |
| Pull Requests | Review, CI checks, and integration (template in `.github/pull_request_template.md`) |
| Actions | Automated CI (Gitleaks, lint, test, build, OpenTofu validate) |
| Releases / Tags | Versioned releases (`v0.1.0`) |
| Environments | `staging` and `production` secret isolation & deployment boundaries |

## Project lifecycle

1. **Idea:** Write problem, target user, constraints, and non-goals in `README.md`.
2. **Planning:** Draft `docs/ROADMAP.md`, `docs/ARCHITECTURE.md`, and `docs/API.md`; create a Milestone and Issues.
3. **Development:** One branch or isolated Git worktree per issue (`wt-new.sh feature/<slug>`).
4. **Quality:** Format, lint, test, build, and `security-scan.sh` before opening a PR.
5. **Staging:** Merge PR -> CI green -> deploy staging -> smoke test.
6. **Production:** Explicit human approval -> deploy production -> verify `/health` -> monitor.
7. **Maintenance:** Fix defects via issues/PRs, review Dependabot weekly, verify free-tier limits and backups.

## Suggested labels (create once per project)

```bash
# Run inside a project repo connected to GitHub:
gh label create "enhancement" --color "a2eeef" --force
gh label create "bug"         --color "d73a4a" --force
gh label create "task"        --color "0075ca" --force
gh label create "security"    --color "b60205" --force
gh label create "infra"       --color "fbca04" --force
gh label create "docs"        --color "0e8a16" --force
gh label create "blocked"     --color "5319e7" --force
```

## Important: Branch protection on GitHub Free (verified)

We verified via the GitHub API that **branch protection on private repositories returns HTTP 403 on GitHub Free**:

> `Upgrade to GitHub Pro or make this repository public to enable this feature.`

Zero-spend mitigation (already set up for you):
1. **Local pre-commit hook** (`install-git-hooks.sh`, auto-installed by `new-project.sh`) blocks `.env`, private keys, `*.tfstate`, and runs `gitleaks protect --staged`.
2. **GitHub Actions CI** runs Gitleaks + stack checks on every PR and push to `main`.
3. **PR workflow discipline**: never push feature work straight to `main`; always branch, open a PR, review the diff, and check CI before merging.
4. *(If a repo is public, you can enable classic branch protection or Rulesets for free in GitHub Settings -> Branches / Rules.)*

## Continuity rule (`CURRENT-STATUS.md` vs GitHub Issues)

- **GitHub Issues** = canonical list of tasks and bugs.
- **`docs/CURRENT-STATUS.md`** = short handoff snapshot for resuming after a reboot, break, or quota exhaustion (completed work, branch/worktree, exact tests run, blockers, next 3 tasks).
