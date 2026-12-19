# Phase 9 — Cloud Deployment (Zero-Spend Starter Architecture)

Start with managed serverless free tiers rather than maintaining a VPS.

## Recommended starter stack

```mermaid
flowchart LR
  GH["GitHub (source + PRs)"] --> GHA["GitHub Actions (CI/CD)"]
  GHA --> CF["Cloudflare (DNS, Pages, Workers)"]
  CF --> Users["Users"]
  CF --> SB["Supabase (Postgres + Auth)"]
```

| Need | First choice | Backup / alternative |
|---|---|---|
| Static frontend | Cloudflare Pages | GitHub Pages |
| Lightweight APIs | Cloudflare Workers | Small Go/Python serverless offering |
| PostgreSQL | Supabase | Other managed free Postgres |
| Auth | Supabase Auth | App-managed auth |
| DNS | Cloudflare | Registrar DNS |
| CI/CD | GitHub Actions | None needed initially |
| IaC | OpenTofu | Manual only during throwaway prototypes |

## Free-tier gotchas to recheck LIVE before launching

Free tiers change constantly. Before deploying any project, verify current terms on each provider's pricing page and record the date in the project's `docs/RESOURCE-REGISTER.md` and the central `CLOUD-CATALOG.md`:

- **Supabase Free:** historically limited DB size (e.g. 500 MB), **pauses inactive projects**, and lacks automated point-in-time backups on the free tier. Plan periodic `pg_dump` exports!
- **Cloudflare Free (Pages/Workers/R2):** check current request limits, build minutes, and whether R2/custom features require a payment card on file.
- **GitHub Free:** check Actions minutes for private repos and keep spending limit at **$0**.
- **Do not make Oracle Cloud Free VM or Coolify mandatory for Project #1.** Coolify is a great self-hosted platform later if you rent/own a server (baseline ~2 vCPU, 2 GB RAM, 10 GB disk), not a free hosting provider by itself.

## Launch checklist (staging -> production)

1. **Before staging:**
   - [ ] CI green (`security-scan.sh`, lint, test, build)
   - [ ] `GET /health` endpoint implemented
   - [ ] Staging secrets added to GitHub Environment `staging` (least privilege)
   - [ ] `docs/RESOURCE-REGISTER.md` updated with live-verified limits
2. **Staging deploy & smoke test:**
   - [ ] Deploy staging via GitHub Actions (`deploy.yml`)
   - [ ] Run smoke test: `curl -fsS https://STAGING_URL/health`
   - [ ] Test primary user flow (manually or with `playwright-cli`)
   - [ ] Check logs for errors or leaked fields
3. **Production gate (requires YOUR explicit approval):**
   - [ ] Confirm separate production database/env from staging
   - [ ] Confirm rollback steps in `docs/RUNBOOK.md`
   - [ ] Confirm backup procedure exists
   - [ ] Trigger production deploy manually (`workflow_dispatch`)
   - [ ] Smoke test production `/health` and primary user flow
   - [ ] Update `docs/CURRENT-STATUS.md` and `CLOUD-CATALOG.md`
