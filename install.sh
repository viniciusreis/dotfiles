#!/usr/bin/env bash

set -euo pipefail
cd "$(dirname "$0")"

packages=("$@")
if [ ${#packages[@]} -eq 0 ]; then
  packages=(alacritty hypr nvim tmux waybar wofi zsh)
fi

stow --dotfiles -v "${packages[@]}"
