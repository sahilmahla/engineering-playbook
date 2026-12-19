#!/usr/bin/env bash
set -euo pipefail

# Open or create a Herdr workspace for a project in ~/Developer/projects/<name>.
# Default layout is RAM-safe for 8 GB: "lead" and "dev" tabs.
# Use --full after upgrading to 24 GB RAM: lead, backend, frontend, review, dev.

PROJECTS_DIR="${PROJECTS_DIR:-$HOME/Developer/projects}"
FULL_LAYOUT=0
TARGET=""

usage() {
  cat <<'EOF'
Usage: herdr-project.sh <project-name-or-path> [--full]

Creates a Herdr workspace for the project (if missing) with:
  default: lead, dev
  --full:  lead, backend, frontend, review, dev
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --full)
      FULL_LAYOUT=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    -*)
      echo "Error: unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
    *)
      TARGET="$1"
      shift
      ;;
  esac
done

if [[ -z "$TARGET" ]]; then
  usage >&2
  exit 1
fi

if ! command -v herdr >/dev/null 2>&1; then
  echo "Error: herdr is not installed or not in PATH" >&2
  exit 1
fi
if ! command -v jq >/dev/null 2>&1; then
  echo "Error: jq is required" >&2
  exit 1
fi

if [[ -d "$TARGET" ]]; then
  PROJECT_PATH="$(cd "$TARGET" && pwd)"
  LABEL="$(basename "$PROJECT_PATH")"
elif [[ -d "$PROJECTS_DIR/$TARGET" ]]; then
  PROJECT_PATH="$PROJECTS_DIR/$TARGET"
  LABEL="$TARGET"
else
  echo "Error: project directory not found: $TARGET (checked $PROJECTS_DIR/$TARGET)" >&2
  exit 1
fi

EXISTING_ID="$(
  herdr workspace list 2>/dev/null \
    | jq -r --arg lbl "$LABEL" '.result.workspaces[]? | select(.label == $lbl) | .workspace_id' \
    | head -n 1
)"

if [[ -n "$EXISTING_ID" ]]; then
  echo "Workspace '$LABEL' already exists ($EXISTING_ID). Focusing it."
  herdr workspace focus "$EXISTING_ID" >/dev/null
  exit 0
fi

CREATE_OUT="$(herdr workspace create --cwd "$PROJECT_PATH" --label "$LABEL" --focus)"
WS_ID="$(printf '%s\n' "$CREATE_OUT" | jq -r '.result.workspace_id // .result.workspace.workspace_id // empty')"

if [[ -z "$WS_ID" ]]; then
  echo "Created workspace '$LABEL', but could not parse workspace_id from output:" >&2
  echo "$CREATE_OUT" >&2
  exit 0
fi

# Rename initial tab to "lead" if available
FIRST_TAB_ID="$(
  herdr tab list --workspace "$WS_ID" 2>/dev/null \
    | jq -r '.result.tabs[0]?.tab_id // empty'
)"
if [[ -n "$FIRST_TAB_ID" ]]; then
  herdr tab rename "$FIRST_TAB_ID" "lead" >/dev/null 2>&1 || true
fi

if [[ "$FULL_LAYOUT" -eq 1 ]]; then
  TABS=(backend frontend review dev)
else
  TABS=(dev)
fi

for tab_label in "${TABS[@]}"; do
  herdr tab create --workspace "$WS_ID" --cwd "$PROJECT_PATH" --label "$tab_label" --no-focus >/dev/null
done

echo "Ready: Herdr workspace '$LABEL' ($WS_ID) at $PROJECT_PATH"
echo "Tabs:  lead ${TABS[*]}"
