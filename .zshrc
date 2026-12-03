export ZSH="$HOME/.oh-my-zsh"
export ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

# Repo root when this file is symlinked from ~/.zshrc.
DOTFILES="${${(%):-%N}:A:h}"

ZSH_THEME=""
HYPHEN_INSENSITIVE="true"
HISTSIZE=50000
SAVEHIST=50000
HIST_STAMPS="yyyy-mm-dd"
zstyle ':omz:update' mode reminder

plugins=(
  git
  node
  docker
  docker-compose
)

completions_src="$ZSH_CUSTOM/plugins/zsh-completions/src"
[[ -d $completions_src ]] && fpath=("$completions_src" $fpath)

source "$ZSH/oh-my-zsh.sh"

source "$DOTFILES/zsh/tools.zsh"
source "$DOTFILES/zsh/completions.zsh"
source "$DOTFILES/zsh/aliases.zsh"
source "$DOTFILES/zsh/prompt.zsh"

# Autosuggestions, then syntax highlighting last.
[[ -f $ZSH_CUSTOM/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]] &&
  source "$ZSH_CUSTOM/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh"
[[ -f $ZSH_CUSTOM/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] &&
  source "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
