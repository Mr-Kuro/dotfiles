#!/usr/bin/env zsh
# Restores the ZSH setup on a new Mac. Run from anywhere: zsh ~/dotfiles/bootstrap.sh
set -e

DOTFILES="${0:A:h}"

if ! command -v brew >/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

brew install nvm pnpm hashicorp/tap/terraform
mkdir -p "$HOME/.nvm"

if [ ! -d "$HOME/.oh-my-zsh" ]; then
  RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

# Third-party plugins/themes go here, e.g.:
# git clone https://github.com/zsh-users/zsh-autosuggestions "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions"

[ -f "$HOME/.zshrc" ] && [ ! -L "$HOME/.zshrc" ] && mv "$HOME/.zshrc" "$HOME/.zshrc.bak"
ln -sf "$DOTFILES/.zshrc" "$HOME/.zshrc"

echo "Done. Install Docker Desktop separately, then open a new terminal."
