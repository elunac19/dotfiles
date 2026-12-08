export PATH="$HOME/.local/bin:$PATH"

# Historial
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY HIST_IGNORE_DUPS

autoload -Uz compinit && compinit

alias ls="eza --icons -l --no-filesize --no-permissions --no-user --sort=modified --reverse --grid"
alias lt="eza --icons -l --ignore-glob 'node_modules|.git|content' --no-permissions --no-filesize --no-user --tree --level=2 --sort=modified --reverse"
alias cd="z"

eval "$(starship init zsh)"
eval "$(zoxide init zsh)"   # debe ir al final
