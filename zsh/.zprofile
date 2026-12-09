# Homebrew (macOS / Linuxbrew)
if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [ -x /home/linuxbrew/.linuxbrew/bin/brew ]; then
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
fi

# OrbStack (macOS)
[ -r "$HOME/.orbstack/shell/init.zsh" ] && source "$HOME/.orbstack/shell/init.zsh"

# Standard user paths (rustup/cargo + pkgm/user binaries)
export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"

# Machine-local overrides (not tracked in git)
[ -r "$HOME/.zprofile.local" ] && source "$HOME/.zprofile.local"
