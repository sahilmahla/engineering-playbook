#!/usr/bin/env bash
set -euo pipefail

# Create an isolated Git worktree (and Herdr worktree workspace when inside Herdr).
# Usage: wt-new.sh <branch-name> [base-ref]

BRANCH="${1:-}"
BASE="${2:-main}"

if [[ -z "$BRANCH" || "$BRANCH" == "-h" || "$BRANCH" == "--help" ]]; then
  cat <<'EOF'
Usage: wt-new.sh <branch-name> [base-ref]

Example:
  wt-new.sh feature/auth-backend main
EOF
  [[ -n "$BRANCH" ]] && exit 0 || exit 1
fi

REPO_ROOT="$(git rev-parse --show-toplevel 2>/dev/null)" || {
  echo "Error: run this inside a Git repository" >&2
  exit 1
}

REPO_NAME="$(basename "$REPO_ROOT")"
SAFE_BRANCH="${BRANCH//\//-}"
WT_PATH="$(dirname "$REPO_ROOT")/${REPO_NAME}--${SAFE_BRANCH}"

if ! git rev-parse --verify "$BASE" >/dev/null 2>&1; then
  if git rev-parse --verify "master" >/dev/null 2>&1; then
    BASE="master"
  else
    BASE="HEAD"
  fi
fi

if [[ -e "$WT_PATH" ]]; then
  echo "Error: worktree path already exists: $WT_PATH" >&2
  exit 1
fi

if [[ "${HERDR_ENV:-0}" == "1" ]] && command -v herdr >/dev/null 2>&1; then
  herdr worktree create \
    --cwd "$REPO_ROOT" \
    --branch "$BRANCH" \
    --base "$BASE" \
    --path "$WT_PATH" \
    --label "$SAFE_BRANCH" \
    --no-focus
else
  if git show-ref --verify --quiet "refs/heads/$BRANCH"; then
    git worktree add "$WT_PATH" "$BRANCH"
  else
    git worktree add -b "$BRANCH" "$WT_PATH" "$BASE"
  fi
fi

echo ""
echo "Worktree ready:"
echo "  Branch: $BRANCH (base: $BASE)"
echo "  Path:   $WT_PATH"
echo "Reminder: keep file ownership non-overlapping with other active worktrees."
echo "When done and merged, remove with: git worktree remove \"$WT_PATH\""
