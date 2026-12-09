#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$HOME/.bun/bin:$HOME/.antigravity/bin:$PATH"

if [[ "$OSTYPE" == darwin* ]]; then
  command -v brew >/dev/null 2>&1 || { echo "Install Homebrew first: https://brew.sh" >&2; exit 1; }
  brew bundle check >/dev/null 2>&1 || brew bundle
fi

if ! command -v pkgx >/dev/null 2>&1; then
  curl -Ssf https://pkgx.sh | sh
fi

if ! command -v stow >/dev/null 2>&1; then
  pkgx pkgm install gnu.org/stow
fi

packages=(zsh git tmux)
[[ "$OSTYPE" == darwin* ]] && packages+=(alacritty)
stow -R -t "$HOME" "${packages[@]}"

pkgx pkgm install \
  bun.sh nodejs.org \
  crates.io/bat crates.io/git-delta crates.io/fd-find \
  github.com/junegunn/fzf crates.io/ripgrep \
  neovim.io github.com/tmux/tmux stripe.com cli.github.com

if ! command -v rustup >/dev/null 2>&1; then
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --no-modify-path
fi

command -v agy >/dev/null 2>&1 || curl -fsSL https://antigravity.google/cli/install.sh | bash
command -v claude >/dev/null 2>&1 || curl -fsSL https://claude.ai/install.sh | bash
command -v codex >/dev/null 2>&1 || bun install -g @openai/codex
