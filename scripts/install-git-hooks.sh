#!/usr/bin/env bash
set -euo pipefail

# Install a local pre-commit hook that blocks secrets, .env, private keys, and .tfstate.
# Useful especially on GitHub Free private repos where server-side branch protection is unavailable.
# Usage: install-git-hooks.sh [repo-path]

TARGET="${1:-.}"
cd "$TARGET"

HOOK_PATH="$(git rev-parse --git-path hooks/pre-commit)"
mkdir -p "$(dirname "$HOOK_PATH")"

cat > "$HOOK_PATH" <<'HOOK'
#!/usr/bin/env bash
set -euo pipefail

# Block forbidden files from ever entering a commit
BAD_FILES="$(git diff --cached --name-only --diff-filter=ACM | grep -E '(^|/)\.env($|\.)|\.tfstate($|\.)|\.(pem|key|p12|pfx)$|(^|/)id_(rsa|ed25519)$' | grep -vE '\.env\.example$' || true)"
if [[ -n "$BAD_FILES" ]]; then
  echo "BLOCKED by pre-commit hook: forbidden sensitive file(s) staged:" >&2
  echo "$BAD_FILES" >&2
  exit 1
fi

# Run Gitleaks on staged changes if installed
if command -v gitleaks >/dev/null 2>&1; then
  gitleaks protect --staged --no-banner --redact
fi
HOOK

chmod +x "$HOOK_PATH"
echo "Installed pre-commit hook at $HOOK_PATH"
