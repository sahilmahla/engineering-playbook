# Phase 8 — CI/CD and OpenTofu (Infrastructure as Code)

Use **GitHub Actions** for CI/CD and **OpenTofu** (`tofu 1.13.12`, installed) for infrastructure. Do not build a custom CI server or deployment dashboard.

## CI/CD pipeline design

```mermaid
flowchart LR
  PR["Branch / PR"] --> Scan["Gitleaks secret scan"]
  Scan --> Checks["Format, lint, unit tests, build"]
  Checks --> Review["Human review & merge"]
  Review --> Staging["Deploy staging + smoke test"]
  Staging --> Gate["Human approval gate"]
  Gate --> Prod["Deploy production + smoke test"]
```

Templates already created:
- `templates/project-template/.github/workflows/ci.yml` — Gitleaks enabled by default; Go, Python/uv/ruff, Web/npm, OpenTofu, and Trivy jobs ready to uncomment.
- `templates/project-template/.github/workflows/deploy-cloudflare.yml.example` — staging deploy on `main`, manual `workflow_dispatch` gate for production with `environment: production` and smoke tests.
- `templates/service-template/.github/workflows/ci.yml` — lightweight single-service CI.

## Environment separation

| Environment | Purpose | Trigger / Approval |
|---|---|---|
| `development` | Local coding & tests | Developer machine |
| `staging` | Pre-production verification | Merge to `main` after green CI |
| `production` | Real users & real data | Manual trigger + explicit human approval |

> **GitHub Actions free-tier note:** Check your included minutes & repository visibility in GitHub Billing -> Spending limits. Keep spending limit at **$0** so paid overages cannot happen.

## OpenTofu starter (`infrastructure/`)

Every project scaffolded from `project-template` includes a validated OpenTofu skeleton:

```text
infrastructure/
├── README.md
├── versions.tf                   # Terraform/OpenTofu version + commented remote backend & provider
├── variables.tf                  # project_name, environment (validated enum)
├── main.tf                       # locals + commented Cloudflare DNS example
├── outputs.tf                    # name_prefix
└── envs/
    ├── staging.tfvars.example
    └── production.tfvars.example
```

Local check (needs no cloud credentials):

```bash
cd infrastructure
tofu fmt -check -recursive
tofu init -backend=false
tofu validate
```

## Non-negotiable OpenTofu rules

1. **Never commit** `*.tfstate`, `*.tfstate.*`, `.terraform/`, or real `*.tfvars` (blocked by `.gitignore` and your pre-commit hook).
2. Configure an **encrypted remote state backend** before managing real staging/production resources (e.g., Cloudflare R2 S3-compatible bucket — verify current free-tier limits first).
3. Always save and inspect plans before applying:
   ```bash
   tofu plan -var-file=envs/staging.tfvars -out=staging.tfplan
   tofu show staging.tfplan
   # Only after human review/approval:
   tofu apply staging.tfplan
   ```
4. Never run `tofu destroy` on production without explicit approval.
5. Do not write IaC until you have a real cloud resource to manage.
