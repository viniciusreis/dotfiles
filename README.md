# dotfiles

Personal configuration for a Manjaro / Hyprland / Wayland setup, managed with
GNU Stow.

## Packages

| Package     | Target                |
| ----------- | --------------------- |
| `alacritty` | `~/.config/alacritty` |
| `hypr`      | `~/.config/hypr`      |
| `nvim`      | `~/.config/nvim`      |
| `tmux`      | `~/.config/tmux`      |
| `waybar`    | `~/.config/waybar`    |
| `wofi`      | `~/.config/wofi`      |
| `zsh`       | `~/.zshrc`            |

## Install

Requires GNU Stow 2.4.0+ (`--dotfiles` only handles directories from 2.4.0).

    git clone git@github.com:viniciusreis/dotfiles.git ~/dotfiles
    cd ~/dotfiles && ./install.sh

Each package uses the `dot-` prefix convention — `dot-config/nvim/` becomes
`~/.config/nvim/`. Targets must not already exist; move them aside first.

## Notes

- `nvim/` pins plugins via `lazy-lock.json`; `:Lazy restore` reproduces the
  exact set.
- `tmux/dot-config/tmux/plugins/` is gitignored — TPM clones those itself
  (`prefix + I` after first install).
- Hyprland is configured in Lua (`hyprland.lua`). Since 0.57 the legacy
  `hyprland.conf` is ignored entirely.

