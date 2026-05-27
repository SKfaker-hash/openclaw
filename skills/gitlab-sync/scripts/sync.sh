#!/bin/bash
set -euo pipefail

OPENCLAW_DIR="$HOME/.openclaw"
REMOTE="${OPENCLAW_GITLAB_REPO:?OPENCLAW_GITLAB_REPO not set}"
BRANCH="${OPENCLAW_GITLAB_BRANCH:-main}"
ACTION="${1:-status}"

cd "$OPENCLAW_DIR"

init_repo() {
  if [ ! -d .git ]; then
    git init -b "$BRANCH"
    git remote add origin "$REMOTE"
    cat > .gitignore << 'EOF'
# Sensitive files - never commit
auth-profiles.json
auth.json
exec-approvals.json
*token*
*secret*
*credential*
*.log
logs/
devices/
update-check.json
EOF
    git add .gitignore
    git commit -m "init: gitignore"
  fi

  CURRENT_REMOTE=$(git remote get-url origin 2>/dev/null || true)
  if [ "$CURRENT_REMOTE" != "$REMOTE" ]; then
    git remote set-url origin "$REMOTE"
  fi
}

case "$ACTION" in
  push)
    init_repo
    git add -A
    if git diff --cached --quiet; then
      echo "Nothing to commit. Config is up to date."
    else
      git commit -m "config backup $(date +%Y-%m-%d_%H:%M:%S)"
      git push -u origin "$BRANCH"
      echo "Pushed to $REMOTE ($BRANCH)"
    fi
    ;;
  pull)
    if [ ! -d .git ]; then
      cd "$HOME" && git clone "$REMOTE" ".openclaw-tmp" && cp -r ".openclaw-tmp/." "$OPENCLAW_DIR/" && rm -rf ".openclaw-tmp"
      cd "$OPENCLAW_DIR"
    else
      git pull origin "$BRANCH"
    fi
    echo "Pulled from $REMOTE ($BRANCH)"
    ;;
  status)
    init_repo 2>/dev/null || true
    echo "=== Remote ==="
    git remote -v 2>/dev/null || echo "No remote configured"
    echo "=== Last commit ==="
    git log --oneline -3 2>/dev/null || echo "No commits yet"
    echo "=== Working tree ==="
    git status --short 2>/dev/null || true
    ;;
  *)
    echo "Usage: $0 {push|pull|status}"
    exit 1
    ;;
esac
