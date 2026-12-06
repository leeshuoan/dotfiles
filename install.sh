#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link() {
  local src="$1"
  local dst="$2"

  mkdir -p "$(dirname "$dst")"

  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    echo "ok: $dst -> $src"
    return
  fi

  if [ -e "$dst" ] || [ -L "$dst" ]; then
    echo "skip (already exists): $dst" >&2
    return 1
  fi

  ln -s "$src" "$dst"
  echo "linked: $dst -> $src"
}

link "$DOTFILES_DIR/.tmux.conf"               "$HOME/.tmux.conf"
link "$DOTFILES_DIR/.zshrc"                   "$HOME/.zshrc"
link "$DOTFILES_DIR/alacritty"                "$HOME/.config/alacritty"
link "$DOTFILES_DIR/nvim"                     "$HOME/.config/nvim"
link "$DOTFILES_DIR/scripts/tmux-sessionizer" "$HOME/.local/bin/tmux-sessionizer"
link "$DOTFILES_DIR/skills"                   "$HOME/.gemini/config/skills"
