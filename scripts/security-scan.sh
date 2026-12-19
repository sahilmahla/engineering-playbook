#!/usr/bin/env bash
set -euo pipefail

# Run local security and basic static checks on a repository directory.
# Usage: security-scan.sh [repo-path]

TARGET="${1:-.}"
cd "$TARGET"

FAILED=0

echo "=== Security scan: $(pwd) ==="

# 1. Check tracked sensitive filenames
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "--- Checking tracked filenames for secrets/state ---"
  BAD_FILES="$(git ls-files | grep -E '(^|/)\.env($|\.)|\.tfstate($|\.)|\.(pem|key|p12|pfx)$|(^|/)id_(rsa|ed25519)$' | grep -vE '\.env\.example$' || true)"
  if [[ -n "$BAD_FILES" ]]; then
    echo "FAIL: Sensitive files tracked in Git:" >&2
    echo "$BAD_FILES" >&2
    FAILED=1
  else
    echo "OK: no tracked .env, .tfstate, or key files"
  fi
fi

# 2. Gitleaks scan
if command -v gitleaks >/dev/null 2>&1; then
  echo "--- Running gitleaks ---"
  if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    gitleaks git --no-banner --redact . || FAILED=1
  else
    gitleaks dir --no-banner --redact . || FAILED=1
  fi
else
  echo "SKIP: gitleaks not installed"
fi

# 3. Shellcheck on shell scripts
if command -v shellcheck >/dev/null 2>&1; then
  SCRIPTS=()
  while IFS= read -r -d '' f; do
    SCRIPTS+=("$f")
  done < <(find . -maxdepth 4 -not -path './.git/*' -not -path './node_modules/*' -not -path './.venv/*' -type f -name '*.sh' -print0)
  if [[ "${#SCRIPTS[@]}" -gt 0 ]]; then
    echo "--- Running shellcheck (${#SCRIPTS[@]} scripts) ---"
    shellcheck "${SCRIPTS[@]}" || FAILED=1
  fi
else
  echo "SKIP: shellcheck not installed"
fi

# 4. Trivy filesystem scan (optional)
if command -v trivy >/dev/null 2>&1; then
  echo "--- Running trivy fs (HIGH,CRITICAL) ---"
  trivy fs --severity HIGH,CRITICAL --exit-code 1 . || FAILED=1
else
  echo "INFO: trivy not installed (optional; see docs/06-SECURITY-AND-SECRETS.md)"
fi

if [[ "$FAILED" -ne 0 ]]; then
  echo "=== RESULT: ISSUES FOUND ===" >&2
  exit 1
fi

echo "=== RESULT: PASS ==="
