#!/usr/bin/env bash
# Set up the terminal on Fedora.
#   ./install.sh          install tools and font, then link configs
#   ./install.sh --link   only link configs
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FONT_DIR="$HOME/.local/share/fonts/MesloLGS"

install_packages() {
  sudo dnf install -y zsh alacritty zoxide fzf eza bat git curl tar xz fontconfig util-linux-user \
    zsh-autosuggestions zsh-syntax-highlighting ripgrep fd-find git-delta tmux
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

if [ "${1:-}" != "--link" ]; then
  command -v dnf >/dev/null || { echo "Automatic install needs Fedora (dnf). See \"Manual setup\" in README.md." >&2; exit 1; }
  install_packages
  install_starship
  install_font
fi

link zsh/.zshrc               "$HOME/.zshrc"
link starship/starship.toml   "$HOME/.config/starship.toml"
link alacritty/alacritty.toml "$HOME/.config/alacritty/alacritty.toml"
link bin/term                 "$HOME/.local/bin/term"

# Add the delta settings to git without replacing your own git config
if command -v delta >/dev/null &&
  ! git config --global --get-all include.path | grep -qxF "$REPO/git/delta.gitconfig"; then
  git config --global --add include.path "$REPO/git/delta.gitconfig"
fi

if [ "${1:-}" != "--link" ] && [ "$(getent passwd "$USER" | cut -d: -f7)" != "$(command -v zsh)" ]; then
  chsh -s "$(command -v zsh)"
fi
echo "Done. Open a new terminal."
