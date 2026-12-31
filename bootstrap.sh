#!/usr/bin/env bash
set -euo pipefail

CONFIG_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# zsh
[ -e ~/.zshrc ] && mv ~/.zshrc ~/.zshrc.bak
ln -sfn "$CONFIG_DIR/.zshrc" ~/.zshrc

# Oh My Zsh
if [ ! -d ~/.oh-my-zsh ]; then
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
[ -d "$ZSH_CUSTOM/plugins/zshrinkwrap" ] || \
  git clone --depth=1 https://github.com/mattmc3/zshrinkwrap.git "$ZSH_CUSTOM/plugins/zshrinkwrap"

# Homebrew
if ! command -v brew >/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
brew install starship eza neovim fzf tmux rclone gh
brew install --cask ghostty font-hack-nerd-font
