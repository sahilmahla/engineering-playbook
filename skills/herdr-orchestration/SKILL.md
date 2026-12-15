---
name: herdr-orchestration
description: Coordinate Herdr workspaces, tabs, panes, and agent processes when the user explicitly asks to use Herdr or the agent is operating inside a Herdr pane. Use Herdr's own CLI and current upstream guidance.
---

# Herdr orchestration

## Preconditions
- Confirm `HERDR_ENV=1` and that Herdr commands are available. If not in Herdr, explain that these controls are unavailable; do not invent commands.
- Read the installed/upstream Herdr skill and current CLI help before relying on command syntax. This file is a local workflow policy, not a replacement for upstream command documentation.

## Procedure
1. Inspect current workspace, tabs, panes, and running processes before changing layout or starting an agent.
2. Translate the user's request into a small task with clear owner, files, branch/worktree, acceptance criteria, and reporting path.
3. Use a dedicated Git worktree for independent code changes. Keep file ownership non-overlapping; do not have agents concurrently edit shared files.
4. Start only the requested process/agent. Give it bounded instructions, relevant repository context, and explicit no-go actions (for example, no merge or deployment).
5. Monitor output and status through supported Herdr commands. Relay meaningful blockers/results; avoid duplicate agents or uncontrolled retries.
6. Review worker changes in the owning worktree before integration. Clean up only after checking for uncommitted work.

## Guardrails
- Do not send messages, create external issues, merge, push, or deploy unless explicitly authorized.
- Keep secrets out of prompts and pane output. Respect the user's RAM and free-inference constraints.

## Canonical source
- Herdr upstream skill: https://github.com/herdrdev/herdr/blob/master/skills/herdr/SKILL.md
- Herdr documentation: https://herdr.dev/docs/
