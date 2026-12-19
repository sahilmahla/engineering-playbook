# Phase 5 — Herdr Tech Lead Workflow

Tailored to your **actual** `~/.config/herdr/config.toml` (Omarchy tmux-style keybindings, Herdr `0.9.5`).

## Your actual Herdr keybindings

> **Correction from the generic plan:** Your config uses `ctrl+space` as the prefix (not `ctrl+b`), and detach is `prefix+d` (not `ctrl+b q`).

| Action | Keybinding |
|---|---|
| Prefix | `Ctrl+Space` |
| Detach (keeps session alive) | `Ctrl+Space`, then `d` |
| Help / Keybinding sheet | `Ctrl+Space`, then `?` |
| Reload config | `Ctrl+Space`, then `q` |
| Split horizontal / vertical | `prefix+h` (`Alt+Enter`) / `prefix+v` (`Alt+Shift+Enter`) |
| Zoom pane | `prefix+z` |
| Close pane | `prefix+x` (`Alt+Esc`) |
| Focus panes | `Ctrl+Alt+Arrows` |
| New tab / rename tab / close tab | `prefix+c` / `prefix+r` / `prefix+k` |
| Switch tab | `prefix+1..9` or `Alt+1..9` |
| Previous / next tab | `Alt+Left` / `Alt+Right` |
| New workspace / rename / close | `prefix+Shift+c` / `prefix+Shift+r` / `prefix+Shift+k` |
| Previous / next workspace | `Alt+Up` / `Alt+Down` |
| Copy mode | `prefix+[` |

Reattach anytime with: `herdr`. Detaching keeps panes running until logout/reboot — **Git commits and `docs/CURRENT-STATUS.md` are your real crash/reboot recovery mechanism.**

## Workspace vs Worktree (do not confuse them)

- **Workspace** = project boundary (one per project, e.g. `job-portal`).
- **Tab** = role/work area (`lead`, `dev`, or later `backend`, `frontend`, `review`).
- **Git worktree** = code-isolation boundary (separate directory + branch sharing one `.git`).

## Quick commands (using your helper scripts)

```bash
# Open or create a RAM-safe project workspace (tabs: lead, dev)
~/Developer/shared/scripts/herdr-project.sh my-project

# After upgrading to 24 GB RAM, open the full 5-tab layout:
~/Developer/shared/scripts/herdr-project.sh my-project --full

# Create an isolated Git worktree (auto-uses `herdr worktree create` when HERDR_ENV=1)
cd ~/Developer/projects/my-project
~/Developer/shared/scripts/wt-new.sh feature/auth-backend main

# Inspect live state
herdr workspace list
herdr worktree list
git worktree list
```

## RAM parallelism strategy (8 GB now vs 24 GB later)

| Workload | 8 GB RAM now | 24 GB RAM after upgrade |
|---|---|---|
| Herdr + Neovim + light browser | Fine | Comfortable |
| 1 active coding agent | **Recommended default** | Comfortable |
| 2 agents (lead + 1 worker or reviewer) | Use sparingly | Practical default |
| 3 agents | Avoid | Occasional, truly independent tasks only |
| Docker DB + agents | Keep stopped unless actively testing | Practical |
| Local LLMs | Never (policy) | Never (policy) |

## Role ownership rules

| Role | Owns | Must NOT do |
|---|---|---|
| **Lead agent** | Plan, `docs/API.md` contract, task breakdown, integration, final review | Silently overwrite a worker's uncommitted files |
| **Backend worker** | Backend files & backend tests in its own worktree | Touch frontend files |
| **Frontend worker** | Frontend files & frontend tests in its own worktree | Touch backend files |
| **Reviewer** | Diff review, tests, security & edge-case findings | Rewrite implementation without coordination |
| **You** | Plan approval, PR merges, secrets, production deploys | Delegate spending or prod approvals |

## Handoff / resume prompt (copy-paste when resuming)

```text
Read AGENTS.md, README.md, docs/CURRENT-STATUS.md, docs/ARCHITECTURE.md,
and docs/DECISIONS.md. Inspect git status, branch, and recent commits.
Summarize where we stopped and propose the next smallest verifiable task
before editing any files.
```

## Critical caveat

Herdr's agent status labels (`working`, `blocked`, `done`, `idle`, `unknown`) are operational hints — **not proof that code is correct or tests passed**. Always inspect the branch, `git diff`, and actual test output before merging.
