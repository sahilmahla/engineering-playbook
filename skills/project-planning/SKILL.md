---
name: project-planning
description: Turn a new project idea or broad request into a decision-ready scope, architecture questions, milestones, and small verifiable tasks. Use before implementation when requirements are unclear or work spans multiple components.
---

# Project planning

## Procedure
1. Read the repository README, `AGENTS.md`, current status, roadmap, decisions, and relevant code. Ask the user only for facts that materially affect scope; state low-risk assumptions.
2. Restate the user problem, audience, desired outcome, constraints, non-goals, and definition of done. Separate known facts from assumptions.
3. Identify risks, dependencies, data/security concerns, and decisions that need human input. Prefer the smallest useful release.
4. Sketch the proposed components and data flow only as deeply as needed. Link relevant existing documentation and avoid choosing technology without a requirement.
5. Break work into ordered, independently reviewable tasks. Each task has outcome, likely files/components, acceptance criteria, and verification method. Identify critical path and parallelizable work.
6. Present the plan for user review before consequential implementation when the request calls for planning or requirements are materially ambiguous.

## Safety and quality
- Do not invent requirements, promise timelines, or treat assumptions as approvals.
- Flag costs, external services, migrations, destructive changes, and production impact.
- Keep the plan maintainable and proportionate; do not create process or infrastructure without a reason.

## Completion report
Summarize scope, decisions, assumptions, milestones, open questions, risks, and the next smallest step.

## References
- GitHub Issues: https://docs.github.com/en/issues
- C4 model: https://c4model.com/
