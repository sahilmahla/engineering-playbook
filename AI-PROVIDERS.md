# AI Provider Policy

## Spending rules

- Zero paid AI spend.
- No paid API keys.
- No prepaid credits.
- No pay-as-you-go.
- No automatic paid fallback.
- Stop when free quotas are exhausted.
- Respect provider terms and rate limits.
- Do not create extra accounts to evade quotas.

## Model execution

- No local LLMs.
- CLI agents may run locally while inference is remote.
- Use only explicitly free provider access.
- Recheck provider limits and policies before use.

## Data protection

- Do not submit secrets, credentials, customer data, or confidential
  employer information to external models.
- Review provider retention and training policies.
- Use synthetic data for experiments.
