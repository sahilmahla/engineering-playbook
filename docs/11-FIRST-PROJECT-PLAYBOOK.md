# Start Your First Project — End-to-End Playbook

Follow this exact sequence to launch Project #1 using the AI Engineering OS.

## Step 1 — Check workstation health

```bash
~/Developer/shared/scripts/os-status.sh
```

Confirm free RAM/disk, `gh` authenticated, `gitleaks` / `shellcheck` / `ruff` / `tofu` available, and Herdr running.

## Step 2 — Scaffold the repository

Pick a name (lowercase, dashes) and template (`project` for full apps, `service` for a single Go/Python service or CLI):

```bash
~/Developer/shared/scripts/new-project.sh my-first-project --template project
```

This automatically:
- Copies `templates/project-template/` into `~/Developer/projects/my-first-project`
- Replaces `{{PROJECT_NAME}}` and `YYYY-MM-DD`
- Initializes `git init -b main`
- Installs the local Gitleaks + sensitive-file `pre-commit` hook
- Scans staged files with `gitleaks`
- Creates the initial commit

## Step 3 — Customize for your chosen stack

```bash
cd ~/Developer/projects/my-first-project
```

1. Fill in `README.md` (problem, user, non-goals) and `docs/ROADMAP.md` (MVP milestone).
2. Fill in `AGENTS.md` with real setup/lint/test/build commands.
3. Uncomment the matching stack job(s) in `.github/workflows/ci.yml` and `.github/dependabot.yml`.
4. Delete any folders you don't need (e.g. drop `infrastructure/` and `database/` for a simple CLI).

## Step 4 — Create the private GitHub repository & Issues

```bash
gh repo create my-first-project --private --source=. --remote=origin --push
gh label create "security" --color "b60205" --force
gh label create "infra"    --color "fbca04" --force
gh label create "task"     --color "0075ca" --force
```

Then create Milestone `v0.1.0 - MVP` and 3–5 small Issues in GitHub (or via `gh issue create`).

## Step 5 — Open in Herdr (RAM-safe layout)

```bash
~/Developer/shared/scripts/herdr-project.sh my-first-project
```

You get a dedicated workspace with:
- `lead` tab — start your coding agent (`opencode`, `agy`, or optional `gemini`)
- `dev` tab — run commands, tests, `lazygit`, or `nvim`

## Step 6 — Plan before coding

Give the lead agent this prompt in the `lead` tab:

```text
Read AGENTS.md, README.md, docs/ROADMAP.md, and docs/CURRENT-STATUS.md.
Also check ~/Developer/engineering-playbook/skills/project-planning/SKILL.md.
Propose the minimal MVP architecture, API contract (docs/API.md if applicable),
and 3–5 small verifiable tasks. Do not write application code yet — wait for my approval.
```

## Step 7 — Implement on a branch (or isolated worktree)

```bash
~/Developer/shared/scripts/wt-new.sh feature/mvp-slice main
```

- On 8 GB RAM, work on **one** active coding task at a time.
- Review diffs (`git diff` or `lazygit`), run tests, and run:
  ```bash
  ~/Developer/shared/scripts/security-scan.sh .
  ```
- Push branch, open PR with `gh pr create`, confirm GitHub Actions CI passes, review, then merge!

## Step 8 — Deploy staging (when MVP is ready)

Follow [08-CLOUD-DEPLOYMENT.md](08-CLOUD-DEPLOYMENT.md):
- Verify free-tier limits in `docs/RESOURCE-REGISTER.md`
- Rename `.github/workflows/deploy-cloudflare.yml.example` -> `deploy.yml` and set GitHub Environment secrets
- Deploy staging -> smoke test `/health` -> approve production manually -> update `docs/RUNBOOK.md` and `docs/CURRENT-STATUS.md`.

## Optional: add Gemini CLI later

If you want Gemini CLI alongside OpenCode:

```bash
npm install -g @google/gemini-cli
gemini   # Choose "Sign in with Google" — do NOT configure a paid API key
```
