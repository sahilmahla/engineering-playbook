---
name: code-review
description: Review a proposed diff for bugs, regressions, security risks, maintainability, and missing verification. Use when asked to review code or before presenting a significant implementation.
---

# Code review

## Procedure
1. Read repository instructions and the complete diff, including surrounding code and relevant tests. Establish the intended behavior.
2. Trace changed paths and callers. Check boundary cases, error handling, concurrency, data integrity, compatibility, permissions, and resource use as relevant.
3. Look for secrets, injection, unsafe deserialization, authorization gaps, vulnerable dependency changes, and sensitive logging.
4. Check tests against behavior and failure cases. Report missing coverage only when it matters to confidence.
5. Report actionable findings first, ordered by severity. Each finding includes file/line, concrete scenario, impact, and a suggested fix. Separate findings from questions and optional suggestions.

## Review rules
- Report only issues introduced by the diff or materially worsened by it. Do not invent findings or nitpick style already enforced by tooling.
- If no actionable findings are found, say so and mention review limits or checks not performed.
- Do not edit files unless the user also asked for fixes.

## Reference
- OWASP Code Review Guide: https://owasp.org/www-project-code-review-guide/
