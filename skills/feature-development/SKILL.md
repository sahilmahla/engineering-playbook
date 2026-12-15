---
name: feature-development
description: Implement a scoped feature in an existing codebase while following its architecture, conventions, security boundaries, and acceptance criteria. Use for feature requests after scope is understood.
---

# Feature development

## Procedure
1. Read repository instructions and relevant docs; inspect the affected code and working tree. Preserve unrelated user changes.
2. Confirm the expected behavior and acceptance criteria. If a key behavior is ambiguous, ask or state a safe assumption before relying on it.
3. Identify the smallest implementation path, affected interfaces/data, compatibility concerns, and verification steps.
4. Implement in focused changes using established patterns. Avoid unrelated cleanup, unnecessary dependencies, generated files, and broad refactors.
5. Add or update the most relevant checks and documentation when requested or required by repository policy. Do not claim checks that were not run.
6. Review the diff for correctness, error handling, security, accessibility where relevant, and accidental changes.

## Guardrails
- Do not commit, push, publish, deploy, migrate production data, or alter secrets unless explicitly authorized.
- Never place credentials in source, fixtures, logs, or command output.
- Preserve compatibility unless the request explicitly allows breaking changes; call out unavoidable breaks.

## Completion report
State behavior implemented, important files changed, checks actually performed, risks/limitations, and any follow-up needed.

## References
- Keep project-specific commands and style authoritative in its `AGENTS.md` and contributor docs.
