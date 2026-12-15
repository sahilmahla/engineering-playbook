---
name: security-review
description: Assess code, configuration, dependencies, or a design for practical security weaknesses and recommend proportionate mitigations. Use for security-sensitive changes, authentication, authorization, data handling, or release review.
---

# Security review

## Procedure
1. Establish scope, assets, trust boundaries, attacker capabilities, sensitive data, and deployment context. Read project security policy.
2. Inspect changed code/configuration and relevant call paths for authentication, authorization, validation, injection, secrets, cryptography, dependency, logging, and data-retention risks.
3. Use OWASP ASVS and applicable ecosystem/vendor security guidance as checklists; verify version-specific claims against primary sources.
4. For each finding, describe the affected asset, exploit preconditions, impact, evidence, severity rationale, and practical remediation. Separate confirmed issues from questions.
5. Recommend focused fixes and safe verification. Escalate exposed credentials through the approved secret-rotation process without reproducing them in output.

## Safety
- Do not exploit live systems, access data beyond authorization, publish vulnerabilities, or run destructive scans.
- Never print, copy into reports, or commit secret values. Do not weaken controls to make tests pass.

## References
- OWASP ASVS: https://owasp.org/www-project-application-security-verification-standard/
- OWASP Top 10: https://owasp.org/www-project-top-ten/
- NIST SSDF: https://csrc.nist.gov/Projects/ssdf
