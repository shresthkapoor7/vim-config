#!/usr/bin/env bash
set -e -u -o pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
NVIM_CONFIG="$HOME/.config/nvim"
STAGING="$(mktemp -d)"

cleanup() { rm -rf "$STAGING"; }
trap cleanup EXIT

echo "Restoring nvim config from $REPO_DIR to $NVIM_CONFIG..."

# Stage all files first — if anything fails, STAGING is cleaned up and NVIM_CONFIG is untouched
rsync -a \
  --exclude='.git' \
  --exclude='.DS_Store' \
  --exclude='restore.sh' \
  --exclude='NEOVIM_GUIDE.md' \
  --exclude='.claude' \
  "$REPO_DIR/" "$STAGING/"

# All copies succeeded — now atomically swap
BACKUP="$HOME/.config/nvim.bak.$(date +%Y%m%d_%H%M%S)"
if [ -e "$NVIM_CONFIG" ]; then
  echo "Backing up existing config to $BACKUP"
  mv "$NVIM_CONFIG" "$BACKUP"
fi

mv "$STAGING" "$NVIM_CONFIG"
trap - EXIT  # staging is now NVIM_CONFIG, don't delete it

echo "Done. Open nvim and lazy will sync plugins automatically."
