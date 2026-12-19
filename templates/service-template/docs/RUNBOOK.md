# Runbook — {{PROJECT_NAME}}

- **Owner / approval:** Repository owner (Sahil)
- **Health check:** TODO (`curl -fsS http://127.0.0.1:8080/health`)
- **Logs:** stdout/stderr (never log secrets or PII)
- **Rollback:** Revert commit via PR and redeploy previous artifact
- **Secrets rotation:** Update env/GitHub Environment secret, redeploy, revoke old key
