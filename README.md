# dotfiles

A terminal setup for Fedora and macOS: Alacritty, zsh and Starship on a dark gray, transparent
background with Catppuccin Mocha style accents,
plus zoxide, eza, fzf, bat, ripgrep, fd, git-delta, tmux and the MesloLGS Nerd Font.

Jump to [Fedora](#quick-install-fedora), [macOS](#macos) or [other Linux](#manual-setup-other-linux-distributions).

## Quick install (Fedora)

    sudo dnf install -y git
    git clone https://github.com/elunac19/dotfiles.git ~/Projects/dotfiles
    cd ~/Projects/dotfiles
    ./install.sh

Run it as your normal user, not with `sudo`; it asks for your password when needed.
Then log out and back in (so zsh becomes your shell) and open Alacritty.

Existing config files are renamed to `*.bak.<date>`. Keep the folder where it is:
your configs are links into it.

## macOS

1. Install [Homebrew](https://brew.sh), and follow the "Next steps" it prints. This also gives you `git`.
2. Get the repository and run the script:

       git clone https://github.com/elunac19/dotfiles.git ~/Projects/dotfiles
       cd ~/Projects/dotfiles
       ./install.sh

3. Install Alacritty from its [releases page](https://github.com/alacritty/alacritty/releases/latest)
   (the `.dmg` file). Homebrew disabled its Alacritty package because the app fails Apple's
   Gatekeeper check, so macOS blocks the first launch. If you trust the download, allow it in
   System Settings, Privacy & Security.

Then quit and reopen Alacritty. zsh is already the default shell on macOS.

On macOS the font is larger (13) and the left Option key acts as Alt.

## Manual setup (other Linux distributions)

The script installs automatically on Fedora and macOS only. Elsewhere:

1. With your package manager, install `zsh`, `alacritty`, `zoxide`, `fzf`, `eza`, `bat`, `git`, `curl`, `zsh-autosuggestions`, `zsh-syntax-highlighting`, `ripgrep`, `fd`, `git-delta`, `tmux` and `jq`.
   Package names vary. The two zsh plugins are loaded from `/usr/share/<name>/`; adjust `zsh/.zshrc` if yours differ.
2. Install Starship:

       mkdir -p ~/.local/bin
       curl -fsSL https://starship.rs/install.sh | sh -s -- -b ~/.local/bin

3. Install the font from [Nerd Fonts](https://www.nerdfonts.com/font-downloads):

       curl -fLO https://github.com/ryanoasis/nerd-fonts/releases/latest/download/Meslo.tar.xz
       mkdir -p ~/.local/share/fonts/MesloLGS
       tar -xJf Meslo.tar.xz -C ~/.local/share/fonts/MesloLGS --wildcards 'MesloLGSNerdFont*.ttf'
       fc-cache -f

4. Link the configs and make zsh your shell:

       ./install.sh --link
       chsh -s "$(command -v zsh)"

## What you get

- `ls`: eza grid with icons, sorted by modification time
- `lt`: two-level tree
- `cd`: zoxide, so `cd proj` jumps to a folder you have visited before
- Tab completion menu, history suggestions, syntax highlighting and a shared history of 10,000 commands
- fzf key bindings: Ctrl+R, Ctrl+T, Alt+C
- `term --manual`: a cheat sheet for all the tools, available from any folder
- Prompt with git branch, change counts, git email and command duration
- Claude Code status line: model, folder, git, context tokens, cost and usage limits
- A desktop notification, named after the project folder, when Claude Code needs you
- Catppuccin Mocha colors in fzf, bat, delta, eza, tmux and the zsh plugins
- `tmux-project`: opens a tmux workspace for a folder, with a work pane, a terminal and a live commit graph
- Git shortcuts: `git st` and `git lg`; `tre` for a file tree
- Global Claude Code git rules (`claude/CLAUDE.md`): commit format and no AI attribution lines
- Borderless, semi-transparent Alacritty window; Shift+Enter sends a new line in apps that support it

## Changing the config

Edit the files as usual, then commit in this folder.

| Repository file            | Linked to                            |
| -------------------------- | ------------------------------------ |
| `zsh/.zshrc`               | `~/.zshrc`                           |
| `starship/starship.toml`   | `~/.config/starship.toml`            |
| `alacritty/alacritty.toml` | `~/.config/alacritty/alacritty.toml` |
| `bin/term`                 | `~/.local/bin/term`                  |
| `bin/tmux-project`         | `~/.local/bin/tmux-project`          |
| `claude/statusline.sh`     | `~/.claude/statusline.sh`            |
| `claude/notify.sh`         | `~/.claude/notify.sh`                |
| `claude/CLAUDE.md`         | `~/.claude/CLAUDE.md`                |
| `tmux/tmux.conf`           | `~/.config/tmux/tmux.conf`           |

On macOS, `alacritty/alacritty.toml` is linked to `~/.config/alacritty/base.toml`, and
`alacritty/macos.toml` (Mac-only settings, which import it) to `~/.config/alacritty/alacritty.toml`.
