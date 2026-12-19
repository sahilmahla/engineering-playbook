# Phase 11 — Cost Control, Governance & Scaling

## Permanent zero-spend rules

Every tool, model, and cloud service must pass this check before adoption:

| Check | Requirement |
|---|---|
| AI inference | Free access only (OpenCode free models, Antigravity CLI, or optional free Google-auth Gemini CLI) |
| API keys | **No** paid API keys or prepaid credits |
| Automatic fallback | **Disabled** — stop when free quota runs out |
| Local LLMs | **None** (policy + hardware decision; unchanged after 24 GB upgrade) |
| Cloud hosting | Free tier only; verify current terms & pause policies |
| Payment cards | Avoid services requiring a card where possible |
| Overages | Set spending limits to **$0** / disable pay-as-you-go |
| Quota fairness | Never create extra accounts to bypass rate limits |

## Portfolio layout

```text
~/Developer/
├── engineering-playbook/   # 1 shared private manual (rules, skills, templates, scripts, docs)
├── projects/
│   ├── project-1/          # Own repo, Issues, CI/CD, Resource Register, Runbook
│   └── project-2/          # Own repo, Issues, CI/CD, Resource Register, Runbook
├── platform/               # ONLY genuinely shared multi-project infra
├── experiments/            # Throwaway prototypes (synthetic data only)
└── shared/scripts/         # Symlinks to engineering-playbook/scripts/*
```

Every project tracks its free-tier exposure in its own `docs/RESOURCE-REGISTER.md`. Cross-project services live in `~/Developer/engineering-playbook/CLOUD-CATALOG.md`.

## What to deliberately NOT build

| Temptation | Decision | Why |
|---|---|---|
| Custom AI orchestrator / dashboard | No | Herdr + GitHub Projects + monitoring already cover this |
| Local LLM server | No | Conflicts with policy and laptop RAM/battery |
| Always-on multi-agent swarm | No | Burns RAM and free quotas |
| Full Prometheus/Grafana/Loki | Defer | Too much ops overhead before real traffic |
| Mandatory Oracle Free VM | No | Unreliable capacity |
| Paid API fallback | Never | Breaks zero-spend policy |
| Multiple task trackers | No | Creates split-brain state against GitHub Issues |

## When to scale (triggers, not guesses)

- **Upgrade RAM (8 -> 24 GB):** enables comfortable 2-agent workflows (lead + worker/reviewer) and occasional local Docker DB.
- **Add Gemini CLI as second interface:** when OpenCode free quotas hit friction (`npm install -g @google/gemini-cli`, Sign in with Google).
- **Add Infisical:** when 3+ projects share rotating secrets that become painful in GitHub Env Secrets.
- **Consider Coolify / VPS:** only when a project outgrows serverless free tiers or needs persistent containers and budget allows.
- **Improve skills:** after each real project milestone, update `skills/*/SKILL.md` with lessons you actually hit — don't invent hypothetical rules.
