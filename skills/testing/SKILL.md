---
name: testing
description: Choose, write, and run focused checks that provide evidence for a code change or diagnose a failure. Use when adding behavior, fixing a bug, or assessing release readiness.
---

# Testing

## Procedure
1. Read project instructions for supported test commands, framework, and any user constraints. Inspect existing tests and CI before choosing tools.
2. Map the changed behavior to acceptance criteria and risks. Select the smallest useful checks: unit, integration, contract, end-to-end, accessibility, performance, or security as appropriate.
3. Cover normal behavior, meaningful edge cases, and failure paths. Keep tests deterministic, isolated, and representative; avoid depending on live services unless explicitly intended.
4. Run only checks authorized by the task and safe for the environment. Do not run destructive, costly, or production-targeting tests without explicit approval.
5. Report exact commands and outcomes. If a check cannot run, explain the blocker and do not imply it passed.

## Principles
- Prefer observable behavior over implementation details.
- Do not add tests solely to increase counts; test risks and requirements.
- Treat flaky tests as defects to investigate, not as noise to hide.

## References
- Google Testing Blog: https://testing.googleblog.com/
- Testing Trophy (context, not a mandate): https://kentcdodds.com/blog/the-testing-trophy-and-testing-classifications
