# Phase 7 — Security and Secrets Management

## Layered secrets model

| Secret type | Where it lives | Never put it in |
|---|---|---|
| Local dev credentials | Project-local `.env` (gitignored) | Git, shared global `.env`, AI prompts |
| Example variable names | `.env.example` (placeholders only) | Real tokens |
| CI / deploy credentials | GitHub Actions **Environment** secrets (`staging`, `production`) | Workflow YAML, source code |
| Cloud deploy identity | OIDC short-lived tokens where supported; otherwise least-privilege scoped API token | Admin / root keys |
| Multi-project shared secrets | Infisical (optional later; verify free-plan limits first) | Plaintext notes |
| Production DB password | Provider secret storage / GitHub `production` Environment | Developer laptop `.env` |

## Practical security gate (before every PR / deploy)

1. No secrets, `.env`, private keys, or `*.tfstate` in Git.
2. Dependencies updated (Dependabot enabled).
3. Tests and linter pass.
4. Build passes.
5. `tofu plan` reviewed (if infrastructure changed).
6. Explicit human approval for merges & production deployments.

## Local tooling already installed

- **`gitleaks 8.30.1`** — secret scanner.
- **`install-git-hooks.sh`** — installs a local `.git/hooks/pre-commit` hook that blocks `.env`, `*.tfstate`, `*.pem`, `*.key`, `id_rsa`, `id_ed25519` and runs `gitleaks protect --staged --no-banner --redact`.
  - Auto-installed on new projects by `new-project.sh`.
  - Already installed on `engineering-playbook`.
  - Install on any existing repo: `~/Developer/shared/scripts/install-git-hooks.sh .`
- **`security-scan.sh`** — runs tracked-filename check + `gitleaks` + `shellcheck` + optional `trivy fs`.

## What to add in stages (not on day one)

| Tool | When to add | How |
|---|---|---|
| **Dependabot** | Already templated in `.github/dependabot.yml` | Uncomment your stack (`gomod`, `uv`, `npm`) |
| **GitHub CodeQL** | Public repos or supported setups | GitHub Settings -> Code security |
| **Trivy** | Before shipping containers or production IaC | `mise use -g trivy` or `sudo pacman -S --needed trivy`, then uncomment the Trivy job in `ci.yml` |
| **Infisical** | Only when multiple projects share secrets that outgrow GitHub Env Secrets | Verify current free-tier limits before adopting |

## If a secret is ever committed accidentally

1. **Assume it is compromised immediately** — rotate/revoke it at the provider first.
2. Removing it in a new commit does **not** remove it from Git history.
3. Clean history only with deliberate care (e.g., `git filter-repo`) and explicit approval before any force-push.
4. Log the incident in `docs/INCIDENTS.md`.

## AI provider data safety

- Never paste `.env` values, tokens, private keys, customer records, or confidential employer code into external coding agents.
- Use synthetic/fake data for local experiments and tests.
- Free-tier providers may have different retention/training policies — recheck before sharing sensitive repos.
