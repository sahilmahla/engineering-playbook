---
name: deployment
description: Prepare, execute, verify, or roll back an application deployment. Use for release work, deployment workflow changes, or diagnosing a rollout; production actions require explicit user approval.
---

# Deployment

## Prepare
1. Read deployment policy, runbook, CI workflow, environment configuration, and current release status.
2. Identify target environment, artifact and source revision, migrations, secrets/config changes, costs, dependencies, and rollback path.
3. Verify build and required checks in a non-production context. Confirm backups and migration compatibility when data changes.
4. Produce a concise deployment plan with expected impact, verification signals, and abort/rollback criteria.

## Execute and verify
1. Obtain explicit approval before production deployment or any action that can affect users or incur material cost.
2. Use the documented pipeline and least-privilege credentials. Never place secrets in commands, logs, or chat.
3. Observe health, logs, smoke checks, and key user flows after rollout. Stop or roll back when agreed criteria fail.
4. Record revision, environment, outcome, checks, and follow-up in the release record/runbook.

## Guardrails
- Never deploy unreviewed or untraceable artifacts. Do not bypass approval gates or make an irreversible migration without an approved recovery plan.
- Distinguish staged/prepared from actually deployed.

## References
- GitHub Actions deployments: https://docs.github.com/en/actions/how-tos/deploy
- Google SRE, release engineering: https://sre.google/sre-book/release-engineering/
