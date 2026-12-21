#!/usr/bin/env bash
set -euo pipefail

if [[ -n "${ORCA_WORKTREE_PATH:-}" ]]; then
  cd "$ORCA_WORKTREE_PATH"
else
  cd "$(cd "$(dirname "$0")/.." && pwd)"
fi

if [[ -f .env ]]; then
  echo "Leaving existing .env in place."
else
  cat > .env <<'EOF'
# Local development values. Replace SECRET_KEY before any shared deployment.
SECRET_KEY=local-dev-secret-key
# Absolute path to a directory with cbr/cbz files.
COMICS_SRC_PATH=/Users/javi.manzano/Data/comics
# Absolute path where comics should be extracted.
COMICS_EXTRACT_PATH=/Users/javi.manzano/Data/comics-extracted
EOF
  echo "Wrote .env with local development values."
fi

uv sync
