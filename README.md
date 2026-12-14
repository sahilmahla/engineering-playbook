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

- AGENTS.md: universal agent operating instructions
- *-POLICY.md: detailed engineering policies
- skills/: reusable procedures
- templates/: project and service templates
