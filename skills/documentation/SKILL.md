---
name: documentation
description: Create or update project documentation so it accurately explains current behavior, setup, decisions, operations, or interfaces. Use when code or workflows change or documentation is requested.
---

# Documentation

## Procedure
1. Identify the intended reader and question the document must answer. Read existing docs and repository conventions first.
2. Verify every factual claim against current code, configuration, commands, or primary vendor documentation. Mark unknowns instead of guessing.
3. Update the smallest authoritative document. Avoid duplicated facts; link to the source of truth where possible.
4. Include prerequisites, exact safe commands, expected outcomes, failure/rollback guidance, and ownership when relevant.
5. Check links, examples, paths, version assumptions, and consistency with actual behavior. Do not expose secrets or private data.

## Guardrails
- Do not document planned behavior as if it exists.
- Do not run a command with side effects merely to confirm documentation; inspect or use a safe environment.
- Keep operational procedures explicit about approval boundaries and production scope.

## Completion
Name the document updated and summarize verified content and any unresolved details.
