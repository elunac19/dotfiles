# dotfiles

My terminal setup on Fedora: Alacritty, zsh, Starship, zoxide, fzf, eza, bat and the MesloLGS Nerd Font.

## New computer

Get this repository onto the machine (for example into `~/Projects/dotfiles`), then:

    ./install.sh

Existing config files are renamed to `*.bak.<date>` before linking.
Keep the folder where it is afterwards: the configs are symlinks into it.

## Changing the config

The files in your home folder are links to this repository, so edit them as usual and then:

    git commit -am "Describe the change"

| Repository file            | Linked to                          |
| -------------------------- | ---------------------------------- |
| `zsh/.zshrc`               | `~/.zshrc`                         |
| `starship/starship.toml`   | `~/.config/starship.toml`          |
| `alacritty/alacritty.toml` | `~/.config/alacritty/alacritty.toml` |
