---
name: debugging
description: Investigate a bug, failing command, crash, or unexpected behavior by reproducing it, narrowing the cause with evidence, and making a focused fix. Use when behavior differs from expectation.
---

# Debugging

## Procedure
1. Capture expected versus actual behavior, exact error, environment/version, reproduction steps, and recent relevant changes. Redact secrets and personal data.
2. Inspect instructions, logs, code paths, and existing tests. Reproduce with the smallest safe case; do not alter production state to reproduce.
3. Form a short list of hypotheses and test one at a time using the least invasive observation or experiment.
4. Trace the failure to a root cause. Distinguish confirmed evidence from inference; avoid symptom-only patches.
5. Make the narrowest fix consistent with the architecture. Add a regression check when appropriate and allowed.
6. Re-run the reproduction and relevant checks; inspect the diff and ensure the debugging change did not mask errors or expose data.

## Safety
- Do not delete data, reset state, disable security controls, rotate credentials, or run destructive commands as a diagnostic shortcut.
- For production incidents, follow `incident-response`; prioritize containment and evidence preservation.

## Report
Reproduction, root cause and evidence, fix, checks run, and remaining uncertainty.
