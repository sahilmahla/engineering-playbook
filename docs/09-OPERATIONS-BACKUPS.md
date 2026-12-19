# Phase 10 — Operations, Monitoring, Backups & Incidents

A project is not production-ready just because the deploy command exited `0`.

## Lightweight monitoring (do not over-build on day one)

| Signal | Day-one free tool | Notes |
|---|---|---|
| Uptime | Hosted free uptime monitor | Uptime Kuma needs an always-on host; use it later if you get a server |
| Application errors | Sentry free tier (when live) | Check event quota; never send PII/secrets in error payloads |
| Edge / API logs | Cloudflare dashboard logs | No extra infra |
| Database logs | Supabase dashboard logs | No extra infra |
| CI / deploy failures | GitHub Actions notifications | Already included |

Defer Prometheus, Grafana, Loki, and OpenTelemetry stacks until traffic genuinely justifies operating them.

## Backup strategy

| Data | How to back up | Test restore? |
|---|---|---|
| Source code & docs | Private GitHub repos (plus local clones) | Yes — test cloning |
| Database (Supabase/Postgres) | Scheduled `pg_dump` export to encrypted storage (free tier lacks full managed backups) | **Yes — restore into a local temp DB** |
| OpenTofu state | Protected remote backend + encrypted backup copy | Yes |
| Local `~/Developer` files | Restic encrypted backup (`scripts/backup-local.sh.example`) | **Yes — restore one sample file** |
| Secrets | Provider recovery codes + password manager | Check access yearly |

> **Golden rule:** A backup you have never restored is an untested assumption.

## Setting up Restic backups (when you pick a destination)

```bash
# 1. Install restic (when ready)
mise use -g restic
# or: sudo pacman -S --needed restic

# 2. Copy the template script and create a password file
cp ~/Developer/engineering-playbook/scripts/backup-local.sh.example ~/Developer/shared/scripts/backup-local.sh
mkdir -p ~/.config/restic
# Store a strong passphrase in ~/.config/restic/password (chmod 600) AND in your password manager!

# 3. Initialize your backup repository (e.g. external drive or encrypted remote)
export RESTIC_REPOSITORY="/path/to/backup-drive/restic-repo"
export RESTIC_PASSWORD_FILE="$HOME/.config/restic/password"
restic init

# 4. Dry run first, then run for real
~/Developer/shared/scripts/backup-local.sh
~/Developer/shared/scripts/backup-local.sh --run

# 5. Restore drill (verify you can actually recover a file!)
restic restore latest --target /tmp/restic-drill --include "$HOME/Developer/engineering-playbook/README.md"
```

## Incident & runbook rhythm

- Every deployed project has `docs/RUNBOOK.md` (health check, logs, common failures, rollback, backup/restore date, credential rotation) and `docs/INCIDENTS.md`.
- During an outage: **stabilize/roll back first**, then investigate root cause, then write a short `INC-000X` entry with preventive follow-up issues.
- See `skills/incident-response/SKILL.md` for the full procedure.
