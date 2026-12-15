---
name: incident-response
description: Triage and coordinate a suspected production outage, security event, data loss, or service degradation. Use when real users or production data may be affected.
---

# Incident response

## Priorities
Protect people and data, restore safe service, preserve evidence, communicate clearly, and learn without blame. Follow the organization's incident policy and escalation path.

## Procedure
1. Confirm whether production/users/data are affected. Record start time, symptoms, scope, and confidence; redact sensitive details.
2. Assign an incident lead and keep a timestamped log of observations, decisions, owners, and next update. Escalate to the human service owner promptly.
3. Contain safely: prefer reversible mitigations with limited blast radius. Get explicit approval for production changes, data access, failover, disabling controls, or customer communications.
4. Gather relevant metrics, logs, deploy history, and traces while preserving evidence and access controls. Avoid speculative changes and destructive diagnostics.
5. Verify recovery using user-facing health signals. Continue monitoring and document residual risk and recovery actions.
6. After stabilization, support a blameless review: timeline, contributing factors, impact, what helped, and assigned prevention actions.

## Security incident
Do not investigate beyond authorization or erase evidence. Escalate to the designated security contact; use approved containment and credential-rotation procedures.

## References
- NIST Computer Security Incident Handling Guide: https://csrc.nist.gov/pubs/sp/800/61/r2/final
- Google SRE incident response: https://sre.google/sre-book/managing-incidents/
