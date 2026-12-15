---
name: git-worktrees
description: Create, inspect, or clean up isolated Git worktrees for parallel tasks. Use when work needs a separate checkout without disturbing the current working tree.
---

# Git worktrees

## Before acting
1. Read repository instructions and inspect `git status`, existing worktrees, branches, and remotes. Preserve all uncommitted user changes.
2. Confirm task name, base branch/commit, desired branch name, and worktree location. Check whether the branch or directory already exists.
3. Ensure workers have non-overlapping file ownership; shared files need a single owner or explicit coordination.

## Create and work
1. Create the branch/worktree using documented `git worktree add` syntax and the chosen base. Do not reuse another task's checkout.
2. Verify the new path, branch, and clean starting state before editing. Keep generated build artifacts out of shared paths when possible.
3. On completion, review the diff and report branch, path, commits, and uncommitted changes. Integrate only through the user's requested review/merge workflow.

## Cleanup
- Before removal, inspect status and confirm valuable changes are committed or preserved elsewhere.
- Remove only the worktree explicitly associated with the completed task. Prune stale metadata only after checking paths.
- Never force-delete, reset, or discard uncommitted work to make cleanup convenient.

## References
- Git worktrees: https://git-scm.com/docs/git-worktree
