export EDITOR="nvim"

PS1='%F{183}%m%F{8} :: %F{14}%~%F{yellow} $ %f'

# fzf
command -v fzf >/dev/null 2>&1 && source <(fzf --zsh)

# ssh-agent
_ensure_ssh_agent() {
  local agent_env="$HOME/.ssh/agent.env"

  # Exit codes 0 (keys loaded) and 1 (no keys) both mean the agent is reachable.
  ssh-add -l >/dev/null 2>&1
  if (( $? > 1 )); then
    if [[ -r "$agent_env" ]]; then
      source "$agent_env" >/dev/null
    fi

    ssh-add -l >/dev/null 2>&1
    if (( $? > 1 )); then
      (umask 077; ssh-agent -s >| "$agent_env")
      source "$agent_env" >/dev/null
    fi
  fi

  if [[ -f "$HOME/.ssh/github" ]]; then
    if [[ "$OSTYPE" == darwin* ]]; then
      ssh-add --apple-use-keychain "$HOME/.ssh/github" >/dev/null 2>&1 ||
        ssh-add "$HOME/.ssh/github" >/dev/null 2>&1
    else
      ssh-add "$HOME/.ssh/github" >/dev/null 2>&1
    fi
  fi
}

_ensure_ssh_agent
unset -f _ensure_ssh_agent

# Edit command line in $EDITOR
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^x^e' edit-command-line
bindkey -s '^Xgc' 'git commit -m ""\C-b'

# Aliases
alias -s md="bat"
alias v="nvim"
alias c="cargo"

# Completions
fpath+=("$HOME/.local/share/zsh/site-functions")
autoload -Uz compinit && compinit

# Machine-local overrides (not tracked in git)
[[ -r "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"
