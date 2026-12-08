export PATH="$HOME/.local/bin:$PATH"

# Historial
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY HIST_IGNORE_DUPS

autoload -Uz compinit && compinit
# Tab completion: selectable menu, case-insensitive
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# fzf: Ctrl+R history, Ctrl+T files, Alt+C folders
command -v fzf >/dev/null && source <(fzf --zsh)

# Suggestions from history (accept with right arrow)
[[ -r /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] &&
  source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh

alias ls="eza --icons -l --no-filesize --no-permissions --no-user --sort=modified --reverse --grid"
alias lt="eza --icons -l --ignore-glob 'node_modules|.git|content' --no-permissions --no-filesize --no-user --tree --level=2 --sort=modified --reverse"
alias cd="z"

eval "$(starship init zsh)"
eval "$(zoxide init zsh)"   # after everything that adds shell hooks

# Syntax highlighting must be sourced last
[[ -r /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] &&
  source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
