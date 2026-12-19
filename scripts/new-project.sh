#!/usr/bin/env bash
set -euo pipefail

# Scaffold a new project in ~/Developer/projects/ from engineering-playbook templates.
# Usage:
#   new-project.sh <project-name> [--template project|service] [--with-github-private]

PLAYBOOK_DIR="${PLAYBOOK_DIR:-$HOME/Developer/engineering-playbook}"
PROJECTS_DIR="${PROJECTS_DIR:-$HOME/Developer/projects}"
TEMPLATE="project"
WITH_GITHUB=0
PROJECT_NAME=""

usage() {
  cat <<'EOF'
Usage: new-project.sh <project-name> [--template project|service] [--with-github-private]

Options:
  --template project|service   Template to copy (default: project)
  --with-github-private        Create a private GitHub repo and push initial commit
  -h, --help                   Show this help
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --template)
      [[ $# -ge 2 ]] || { echo "Error: --template requires a value" >&2; exit 1; }
      TEMPLATE="$2"
      shift 2
      ;;
    --with-github-private)
      WITH_GITHUB=1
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
      if [[ -n "$PROJECT_NAME" ]]; then
        echo "Error: unexpected extra argument: $1" >&2
        exit 1
      fi
      PROJECT_NAME="$1"
      shift
      ;;
  esac
done

if [[ -z "$PROJECT_NAME" ]]; then
  usage >&2
  exit 1
fi

if [[ ! "$PROJECT_NAME" =~ ^[a-z0-9][a-z0-9._-]*$ ]]; then
  echo "Error: project name must start with a lowercase letter/digit and contain only [a-z0-9._-]" >&2
  exit 1
fi

case "$TEMPLATE" in
  project) SRC="$PLAYBOOK_DIR/templates/project-template" ;;
  service) SRC="$PLAYBOOK_DIR/templates/service-template" ;;
  *)
    echo "Error: invalid template '$TEMPLATE' (expected project or service)" >&2
    exit 1
    ;;
esac

DEST="$PROJECTS_DIR/$PROJECT_NAME"
if [[ ! -d "$SRC" ]]; then
  echo "Error: template directory not found: $SRC" >&2
  exit 1
fi
if [[ -e "$DEST" ]]; then
  echo "Error: destination already exists: $DEST" >&2
  exit 1
fi

mkdir -p "$PROJECTS_DIR"
cp -R "$SRC" "$DEST"

TODAY="$(date +%Y-%m-%d)"
while IFS= read -r -d '' file; do
  sed -i \
    -e "s/{{PROJECT_NAME}}/$PROJECT_NAME/g" \
    -e "s/YYYY-MM-DD/$TODAY/g" \
    "$file"
done < <(find "$DEST" -type f -print0)

cd "$DEST"
git init -b main >/dev/null
git add .

if [[ -x "$PLAYBOOK_DIR/scripts/install-git-hooks.sh" ]]; then
  "$PLAYBOOK_DIR/scripts/install-git-hooks.sh" "$DEST"
fi

if command -v gitleaks >/dev/null 2>&1; then
  gitleaks protect --staged --no-banner --redact
fi

git commit -m "chore: initial scaffold from ${TEMPLATE}-template" >/dev/null

echo "Created $DEST (branch: main, template: $TEMPLATE)"

if [[ "$WITH_GITHUB" -eq 1 ]]; then
  if ! command -v gh >/dev/null 2>&1; then
    echo "Error: gh CLI not found; skipping GitHub repo creation" >&2
    exit 1
  fi
  gh repo create "$PROJECT_NAME" --private --source=. --remote=origin --push
  echo "Created and pushed private GitHub repository: $PROJECT_NAME"
else
  echo ""
  echo "Next steps:"
  echo "  1. cd $DEST"
  echo "  2. Edit AGENTS.md, README.md, and .github/workflows/ci.yml for your stack"
  echo "  3. When ready, create a private GitHub repo:"
  echo "       gh repo create $PROJECT_NAME --private --source=. --remote=origin --push"
  echo "  4. Open in Herdr:"
  echo "       ~/Developer/shared/scripts/herdr-project.sh $PROJECT_NAME"
fi
