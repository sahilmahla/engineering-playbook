---
name: architecture-design
description: Design or evaluate application architecture, component boundaries, APIs, data flows, and technology choices. Use when a change crosses components or introduces a lasting technical decision.
---

# Architecture design

## Procedure
1. Inspect existing code, deployment, tests, `AGENTS.md`, architecture docs, and decision records. Prefer extending established patterns.
2. Capture requirements and quality attributes: users, scale, availability, latency, security, privacy, operability, cost, and portability. Mark unknowns.
3. Draw a small context/container/component or data-flow view appropriate to the decision. Identify trust boundaries, failure modes, and ownership.
4. Compare viable options against explicit criteria. Include the simplest option and the cost of migration or lock-in; cite current primary documentation for version-sensitive claims.
5. Choose a design, document alternatives and trade-offs in a short ADR when the decision is durable, and define migration/rollback steps if needed.
6. Check the design against existing conventions, security requirements, tests, and operational capability before implementation.

## Guardrails
- Do not redesign unrelated systems or add a service, dependency, database, or abstraction without a demonstrated need.
- Keep secrets out of diagrams, examples, and logs. Identify authorization and data-retention boundaries.
- Surface irreversible schema/API changes and external spend for human approval.

## Deliverable
Problem and constraints; proposed design and diagram; alternatives/trade-offs; security and failure considerations; rollout and verification; unresolved decisions.

## References
- C4 model: https://c4model.com/
- OWASP ASVS: https://owasp.org/www-project-application-security-verification-standard/
