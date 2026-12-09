#!/usr/bin/env bash
# Set up the terminal on Fedora or macOS.
#   ./install.sh          install tools and font, then link configs
#   ./install.sh --link   only link configs
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FONT_DIR="$HOME/.local/share/fonts/MesloLGS"

install_macos() {
  command -v brew >/dev/null || { echo "Install Homebrew first (https://brew.sh), then run this again." >&2; exit 1; }
  brew install starship zoxide fzf eza bat ripgrep fd git-delta tmux jq \
    zsh-autosuggestions zsh-syntax-highlighting
  brew install --cask font-meslo-lg-nerd-font
}

install_packages() {
  sudo dnf install -y zsh alacritty zoxide fzf eza bat git curl tar xz fontconfig util-linux-user \
    zsh-autosuggestions zsh-syntax-highlighting ripgrep fd-find git-delta tmux jq libnotify
}

install_starship() {
  command -v starship >/dev/null || [ -x "$HOME/.local/bin/starship" ] && return 0
  mkdir -p "$HOME/.local/bin"
  curl -fsSL https://starship.rs/install.sh | sh -s -- -y -b "$HOME/.local/bin"
}

install_font() {
  fc-list : family | grep -q 'MesloLGS Nerd Font Mono' && return 0
  local tmp
  tmp="$(mktemp -d)"
  curl -fL -o "$tmp/Meslo.tar.xz" \
    https://github.com/ryanoasis/nerd-fonts/releases/latest/download/Meslo.tar.xz
  mkdir -p "$FONT_DIR"
  tar -xJf "$tmp/Meslo.tar.xz" -C "$FONT_DIR" --wildcards 'MesloLGSNerdFont*.ttf'
  rm -rf "$tmp"
  fc-cache -f "$FONT_DIR"
}

# link <file in repo> <destination>; an existing file is kept as a backup
link() {
  local src="$REPO/$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  [ "$(readlink "$dest" || true)" = "$src" ] && return 0
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    mv "$dest" "$dest.bak.$(date +%Y%m%d%H%M%S)"
  fi
  ln -s "$src" "$dest"
  echo "linked $dest -> $src"
}

OS="$(uname -s)"

if [ "${1:-}" != "--link" ]; then
  if [ "$OS" = Darwin ]; then
    install_macos
  elif command -v dnf >/dev/null; then
    install_packages
    install_starship
    install_font
  else
    echo "Automatic install needs Fedora or macOS. See \"Manual setup\" in README.md." >&2
    exit 1
  fi
fi

link zsh/.zshrc               "$HOME/.zshrc"
link starship/starship.toml   "$HOME/.config/starship.toml"
if [ "$OS" = Darwin ]; then
  link alacritty/alacritty.toml "$HOME/.config/alacritty/base.toml"
  link alacritty/macos.toml     "$HOME/.config/alacritty/alacritty.toml"
else
  link alacritty/alacritty.toml "$HOME/.config/alacritty/alacritty.toml"
fi
link bin/term                 "$HOME/.local/bin/term"
link bin/tmux-project         "$HOME/.local/bin/tmux-project"
link claude/statusline.sh     "$HOME/.claude/statusline.sh"
link claude/notify.sh         "$HOME/.claude/notify.sh"
link claude/CLAUDE.md         "$HOME/.claude/CLAUDE.md"
link tmux/tmux.conf           "$HOME/.config/tmux/tmux.conf"

# Turn on the Claude Code status line, keeping any one you already have
settings="$HOME/.claude/settings.json"
if command -v jq >/dev/null; then
  [ -s "$settings" ] || echo '{}' >"$settings"
  if jq -e 'has("statusLine") | not' "$settings" >/dev/null; then
    updated="$(jq '.statusLine = {type: "command", command: "~/.claude/statusline.sh", refreshInterval: 60}' "$settings")"
    printf '%s\n' "$updated" >"$settings"
  fi
  # No AI attribution lines in commits or pull requests
  updated="$(jq '.attribution = {commit: "", pr: ""}' "$settings")"
  printf '%s\n' "$updated" >"$settings"
  # Desktop notification when Claude needs you, added next to any hooks you have
  if ! grep -q 'notify\.sh' "$settings"; then
    updated="$(jq '.hooks.Notification += [{matcher: "permission_prompt|idle_prompt|elicitation_dialog",
      hooks: [{type: "command", command: "~/.claude/notify.sh"}]}]' "$settings")"
    printf '%s\n' "$updated" >"$settings"
  fi
fi

# Add the delta settings to git without replacing your own git config
if command -v delta >/dev/null &&
  ! git config --global --get-all include.path | grep -qxF "$REPO/git/delta.gitconfig"; then
  git config --global --add include.path "$REPO/git/delta.gitconfig"
fi

if [ "$OS" = Linux ] && [ "${1:-}" != "--link" ] && [ "$(getent passwd "$USER" | cut -d: -f7)" != "$(command -v zsh)" ]; then
  chsh -s "$(command -v zsh)"
fi
if [ "$OS" = Darwin ] && [ ! -d /Applications/Alacritty.app ]; then
  echo "Alacritty is not installed. See \"macOS\" in README.md."
fi
echo "Done. Open a new terminal."
