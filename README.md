# dotfiles

Minimal dotfiles managed with **GNU Stow**, **pkgx**, and **rustup**.

## Setup

```sh
./install.sh
```

What it does:
1. Installs `stow` + `pkgx` (via `Brewfile` on macOS, or `pkgx.sh` on Linux).
2. Symlinks `zsh`, `git`, `tmux` (and `alacritty` on macOS) into `~` with `stow`.
3. Installs CLI tools into `~/.local/bin` via `pkgx pkgm install`.
4. Installs `rustup` natively if missing (never overridden by a meta-manager).

## Machine-local overrides
Put machine-specific config in `~/.zshrc.local`, `~/.zprofile.local`, or `~/.gitconfig.local` (all untracked).
