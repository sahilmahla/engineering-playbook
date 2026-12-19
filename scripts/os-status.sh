#!/usr/bin/env bash
set -euo pipefail

# Health check for the AI Engineering OS workstation.
# Read-only: makes no changes.

echo "=== AI Engineering OS Status ==="
date

echo ""
echo "--- Memory & Disk ---"
free -h | awk 'NR==1 || NR==2 || NR==3'
df -h "$HOME" | awk 'NR==1 || NR==2'

echo ""
echo "--- Tools ---"
for tool in git gh lazygit mise uv python go node npm docker nvim code herdr opencode gemini gitleaks shellcheck ruff tofu trivy restic golangci-lint playwright-cli jq rg fd fzf; do
  if command -v "$tool" >/dev/null 2>&1; then
    printf "  OK      %-15s %s\n" "$tool" "$(command -v "$tool")"
  else
    printf "  MISSING %-15s\n" "$tool"
  fi
done

echo ""
echo "--- Playbook Repo ---"
if [[ -d "$HOME/Developer/engineering-playbook/.git" ]]; then
  git -C "$HOME/Developer/engineering-playbook" status --short --branch
else
  echo "  MISSING ~/Developer/engineering-playbook"
fi

echo ""
echo "--- GitHub Auth ---"
if command -v gh >/dev/null 2>&1; then
  gh auth status 2>&1 | sed 's/^/  /' || true
fi

echo ""
echo "--- Docker Service ---"
if command -v systemctl >/dev/null 2>&1; then
  printf "  enabled=%s active=%s\n" "$(systemctl is-enabled docker 2>/dev/null || true)" "$(systemctl is-active docker 2>/dev/null || true)"
fi

echo ""
echo "--- Herdr ---"
if command -v herdr >/dev/null 2>&1; then
  herdr --version
  herdr integration status 2>&1 | grep -v "not installed" | sed 's/^/  /' || true
  herdr workspace list 2>&1 | jq -r '.result.workspaces[]? | "  ws \(.workspace_id): \(.label) (\(.tab_count) tabs, \(.pane_count) panes)"' 2>/dev/null || true
fi

echo ""
echo "--- Active Git Worktrees in ~/Developer ---"
find "$HOME/Developer" -maxdepth 3 -name ".git" -type d 2>/dev/null | sort | while read -r gitdir; do
  repo="$(dirname "$gitdir")"
  wt_count="$(git -C "$repo" worktree list 2>/dev/null | wc -l)"
  if [[ "$wt_count" -gt 1 ]]; then
    echo "  $repo ($wt_count worktrees)"
    git -C "$repo" worktree list | sed 's/^/    /'
  fi
done
