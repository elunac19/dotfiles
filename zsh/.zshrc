# Homebrew (macOS)
for brew in /opt/homebrew/bin/brew /usr/local/bin/brew; do
  [[ -x $brew ]] && eval "$($brew shellenv)" && break
done
unset brew

export PATH="$HOME/.local/bin:$PATH"

# Load a zsh plugin from Homebrew or the system, if installed
load_plugin() {
  local dir
  for dir in ${HOMEBREW_PREFIX:+$HOMEBREW_PREFIX/share} /usr/share; do
    [[ -r $dir/$1/$1.zsh ]] && source $dir/$1/$1.zsh && return
  done
}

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
load_plugin zsh-autosuggestions

alias ls="eza --icons -l --no-filesize --no-permissions --no-user --sort=modified --reverse --grid"
alias lt="eza --icons -l --ignore-glob 'node_modules|.git|content' --no-permissions --no-filesize --no-user --tree --level=2 --sort=modified --reverse"
alias cd="z"

eval "$(starship init zsh)"
eval "$(zoxide init zsh)"   # after everything that adds shell hooks

# Syntax highlighting must be sourced last
load_plugin zsh-syntax-highlighting
