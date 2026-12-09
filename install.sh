#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

# 1. Ensure stow & pkgx
if [[ "$OSTYPE" == darwin* ]]; then
  command -v brew >/dev/null || { echo "Install Homebrew first: https://brew.sh"; exit 1; }
  brew bundle
else
  command -v pkgx >/dev/null || curl -Ssf https://pkgx.sh | sh
  command -v stow >/dev/null || pkgx pkgm install gnu.org/stow
fi

# 2. Symlink dotfiles
packages=(zsh git tmux)
[[ "$OSTYPE" == darwin* ]] && packages+=(alacritty)
stow -t "$HOME" "${packages[@]}"

# 3. Install CLI tools via pkgx/pkgm
pkgx pkgm install \
  bun.sh nodejs.org \
  crates.io/bat crates.io/git-delta crates.io/fd-find \
  github.com/junegunn/fzf crates.io/ripgrep \
  neovim.io github.com/tmux/tmux stripe.com cli.github.com

# 4. Install rustup natively (if missing)
if ! command -v rustup >/dev/null; then
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
fi

# 5. Agent CLIs (not in pkgx)
command -v agy >/dev/null || curl -fsSL https://antigravity.google/cli/install.sh | bash
command -v claude >/dev/null || curl -fsSL https://claude.ai/install.sh | bash
command -v codex >/dev/null || bun install -g @openai/codex
