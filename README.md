# Engineering Playbook

The central operating manual for my personal AI Engineering OS.

## Purpose

This repository defines how my coding agents and I plan, build, test,
review, secure, deploy, operate, and maintain software projects.

## Core rules

- Free AI inference only. Never use paid APIs or paid fallback.
- No local LLMs.
- GitHub is the source of truth for code, issues, and pull requests.
- Use isolated Git worktrees for parallel work.
- Never allow two agents to edit the same files concurrently.
- Never deploy to production or destroy infrastructure without approval.
- Never commit credentials, secrets, or production state.
- Test and document changes.
- Human approval is required for merges and production releases.

## Structure

- [docs/00-START-HERE.md](docs/00-START-HERE.md): complete operating manual (Phases 1–11), workstation audit, and first-project walkthrough
- `AGENTS.md`: universal agent operating instructions
- `*-POLICY.md`, `PRINCIPLES.md`, `AI-PROVIDERS.md`, `CLOUD-CATALOG.md`: engineering policies and registries
- `skills/`: 14 reusable procedures (`SKILL.md`)
- `templates/`: `project-template/` and `service-template/` (see [templates/README.md](templates/README.md))
- `scripts/`: automation helpers (symlinked into `~/Developer/shared/scripts/`)

## Quick commands

```bash
# Check workstation health
~/Developer/shared/scripts/os-status.sh

# Scaffold a new project
~/Developer/shared/scripts/new-project.sh my-app --template project

# Open a project workspace in Herdr (RAM-safe: lead + dev)
~/Developer/shared/scripts/herdr-project.sh my-app

# Create an isolated Git worktree
~/Developer/shared/scripts/wt-new.sh feature/my-task main

# Run local security + script checks
~/Developer/shared/scripts/security-scan.sh .
```
