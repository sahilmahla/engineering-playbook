---
name: cost-and-quota-management
description: Check and control financial, usage, and quota risks for AI providers, cloud services, CI, and development tools. Use before enabling a provider, integration, automation, or production resource.
---

# Cost and quota management

## Procedure
1. Read the user's current spending policy. For this Engineering OS, assume free inference only, no paid API keys, and no automatic paid fallback unless the user changes that policy.
2. Identify the exact product, plan, account, feature, and action. Read current official pricing, quota, terms, retention, and billing documentation; record the date and links.
3. Check whether a payment card is required, whether overages/autoscaling can bill, what happens at quota exhaustion, and whether fallback is enabled.
4. Prefer hard limits, disabled billing/overages, budget alerts, rate limits, and manual approval. Alerts alone are not a hard cap.
5. Before enabling, summarize expected usage, free-tier limits, uncertainty, cost exposure, and controls. Ask for approval if it can incur charges or conflict with policy.
6. After setup, verify the selected plan and fallback settings in the provider UI/config and document how to monitor and disable usage.

## Guardrails
- Never evade quotas, create accounts to bypass limits, or claim a tier is free without checking current official terms.
- Do not expose API keys or billing details. Do not enable a paid fallback automatically.
- Recheck volatile pricing/quotas at time of use; keep a verification date in the resource register.

## References
- Use the provider's official pricing, limits, billing, and terms pages for each service; third-party summaries are discovery aids only.
