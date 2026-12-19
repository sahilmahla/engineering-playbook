# {{PROJECT_NAME}} — Agent Operating Instructions

Follow `~/Developer/engineering-playbook/AGENTS.md` alongside these service-specific rules.

## Purpose
<!-- One-line summary of this service or CLI tool. -->

## Commands
- Format: `make fmt` (update `Makefile` for the chosen stack)
- Lint: `make lint`
- Test: `make test`
- Build: `make build`
- Security scan: `make scan`

## Rules
- Never commit secrets or `.env` files.
- Never commit directly to `main`; use branches or isolated Git worktrees.
- Zero paid AI spend; no paid API keys or paid fallback.
- Never claim tests passed unless actually executed.
- Update `docs/CURRENT-STATUS.md` before pausing work.
