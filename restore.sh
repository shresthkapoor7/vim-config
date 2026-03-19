#!/usr/bin/env bash
set -e

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
NVIM_CONFIG="$HOME/.config/nvim"

echo "Restoring nvim config from $REPO_DIR to $NVIM_CONFIG..."

# Backup current config if it exists
if [ -d "$NVIM_CONFIG" ]; then
  BACKUP="$HOME/.config/nvim.bak.$(date +%Y%m%d_%H%M%S)"
  echo "Backing up existing config to $BACKUP"
  mv "$NVIM_CONFIG" "$BACKUP"
fi

mkdir -p "$NVIM_CONFIG/lua/shresth/core" "$NVIM_CONFIG/lua/shresth/plugins"

cp "$REPO_DIR/init.lua"                               "$NVIM_CONFIG/init.lua"
cp "$REPO_DIR/lazy-lock.json"                         "$NVIM_CONFIG/lazy-lock.json"
cp "$REPO_DIR/lua/shresth/lazy.lua"                   "$NVIM_CONFIG/lua/shresth/lazy.lua"
cp "$REPO_DIR/lua/shresth/plugins-setup.lua"          "$NVIM_CONFIG/lua/shresth/plugins-setup.lua"
cp "$REPO_DIR/lua/shresth/core/colorscheme.lua"       "$NVIM_CONFIG/lua/shresth/core/colorscheme.lua"
cp "$REPO_DIR/lua/shresth/core/keymaps.lua"           "$NVIM_CONFIG/lua/shresth/core/keymaps.lua"
cp "$REPO_DIR/lua/shresth/core/options.lua"           "$NVIM_CONFIG/lua/shresth/core/options.lua"
cp "$REPO_DIR/lua/shresth/plugins/colorscheme.lua"    "$NVIM_CONFIG/lua/shresth/plugins/colorscheme.lua"
cp "$REPO_DIR/lua/shresth/plugins/editor.lua"         "$NVIM_CONFIG/lua/shresth/plugins/editor.lua"
cp "$REPO_DIR/lua/shresth/plugins/git.lua"            "$NVIM_CONFIG/lua/shresth/plugins/git.lua"
cp "$REPO_DIR/lua/shresth/plugins/lsp.lua"            "$NVIM_CONFIG/lua/shresth/plugins/lsp.lua"
cp "$REPO_DIR/lua/shresth/plugins/nvim-tree.lua"      "$NVIM_CONFIG/lua/shresth/plugins/nvim-tree.lua"
cp "$REPO_DIR/lua/shresth/plugins/telescope.lua"      "$NVIM_CONFIG/lua/shresth/plugins/telescope.lua"
cp "$REPO_DIR/lua/shresth/plugins/terminal.lua"       "$NVIM_CONFIG/lua/shresth/plugins/terminal.lua"
cp "$REPO_DIR/lua/shresth/plugins/treesitter.lua"     "$NVIM_CONFIG/lua/shresth/plugins/treesitter.lua"
cp "$REPO_DIR/lua/shresth/plugins/ui.lua"             "$NVIM_CONFIG/lua/shresth/plugins/ui.lua"

echo "Done. Open nvim and lazy will sync plugins automatically."
