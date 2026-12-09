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

# Catppuccin Mocha colors
export BAT_THEME="Catppuccin Mocha"
export FZF_DEFAULT_OPTS="--color=fg:#cdd6f4,fg+:#cdd6f4,bg+:#313244,hl:#f38ba8,hl+:#f38ba8 \
--color=info:#cba6f7,prompt:#cba6f7,pointer:#f5e0dc,marker:#b4befe,spinner:#f5e0dc,header:#f38ba8,border:#6c7086"
# eza: folders blue, programs green, links teal, dates gray
export EZA_COLORS="di=38;2;137;180;250:ex=38;2;166;227;161:ln=38;2;148;226;213:da=38;2;147;153;178"
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#6c7086"

# Alt+arrows and Ctrl+arrows jump by word instead of printing ";3C" or ";5C"
bindkey '^[[1;3C' forward-word
bindkey '^[[1;3D' backward-word
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word

# fzf: Ctrl+R history, Ctrl+T files, Alt+C folders
command -v fzf >/dev/null && source <(fzf --zsh)

# Suggestions from history (accept with right arrow)
load_plugin zsh-autosuggestions

alias ls="eza --icons -l --no-filesize --no-permissions --no-user --sort=modified --reverse --grid"
alias lt="eza --icons -l --ignore-glob 'node_modules|.git|content' --no-permissions --no-filesize --no-user --tree --level=2 --sort=modified --reverse"
alias tre="eza --tree --level=2 --git-ignore --icons"   # file tree, skips ignored files
alias cd="z"

eval "$(starship init zsh)"
eval "$(zoxide init zsh)"   # after everything that adds shell hooks

# Syntax highlighting must be sourced last
load_plugin zsh-syntax-highlighting
typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[command]="fg=#a6e3a1"
ZSH_HIGHLIGHT_STYLES[builtin]="fg=#a6e3a1"
ZSH_HIGHLIGHT_STYLES[alias]="fg=#a6e3a1"
ZSH_HIGHLIGHT_STYLES[function]="fg=#a6e3a1"
ZSH_HIGHLIGHT_STYLES[unknown-token]="fg=#f38ba8"
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]="fg=#f9e2af"
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]="fg=#f9e2af"
