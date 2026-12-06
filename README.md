# Dotfiles

Personal configuration for Zsh, Alacritty, Neovim, tmux, and Antigravity skills.

## Setup

Clone the repository and run the install script to create all symlinks:

```bash
git clone https://github.com/leeshuoan/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

`install.sh` skips any target path that already exists and does not point to this repository.

## Symlinks

| Source | Target |
| --- | --- |
| `.tmux.conf` | `~/.tmux.conf` |
| `.zshrc` | `~/.zshrc` |
| `alacritty` | `~/.config/alacritty` |
| `nvim` | `~/.config/nvim` |
| `scripts/tmux-sessionizer` | `~/.local/bin/tmux-sessionizer` |
| `skills` | `~/.gemini/config/skills` |

## Prerequisites

- [Neovim](https://neovim.io/)
- [Alacritty](https://alacritty.org/)
- [tmux](https://github.com/tmux/tmux) and [fzf](https://github.com/junegunn/fzf) (for `tmux-sessionizer`)
- Homebrew Zsh plugins: `powerlevel10k`, `zsh-autosuggestions`, `zsh-syntax-highlighting`

## Sources

- https://www.josean.com/posts/how-to-setup-alacritty-terminalurc

