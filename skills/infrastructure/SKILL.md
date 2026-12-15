---
name: infrastructure
description: Plan or change infrastructure as code, cloud resources, networking, identity, or state. Use for OpenTofu/Terraform or provider configuration; apply/destroy and production changes require explicit approval.
---

# Infrastructure changes

## Procedure
1. Read infrastructure policy, provider/version constraints, backend/state guidance, module conventions, and environment boundaries.
2. Inspect repository status and current configuration. Identify target account/project, region, workspace, state, resource ownership, dependencies, and cost exposure.
3. Make the smallest declarative change. Use least privilege, secure defaults, encryption, tagging, and secret references; never commit credentials or state files.
4. Format and validate, then produce a plan using the project's documented safe workflow. Inspect every create/update/replace/destroy and estimate cost where available.
5. Present material or destructive changes for human review. Never run `apply`, `destroy`, state mutation, or production changes without explicit approval.
6. After an approved change, verify actual resources and update diagrams, runbooks, and state recovery notes.

## Guardrails
- Do not assume a plan is harmless: replacement and indirect changes can cause outages/data loss.
- Do not expose state, plan files, credentials, or sensitive outputs.
- Keep environments and state isolated; do not manually edit state as a shortcut.

## References
- OpenTofu docs: https://opentofu.org/docs/
- AWS Well-Architected Framework: https://docs.aws.amazon.com/wellarchitected/latest/framework/welcome.html
