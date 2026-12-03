export PATH="$HOME/.local/bin:$PATH"

export NVM_DIR="$HOME/.nvm"
if [[ -s /opt/homebrew/opt/nvm/nvm.sh ]]; then
  source /opt/homebrew/opt/nvm/nvm.sh
elif [[ -s /usr/local/opt/nvm/nvm.sh ]]; then
  source /usr/local/opt/nvm/nvm.sh
fi
if [[ -s /opt/homebrew/opt/nvm/etc/bash_completion.d/nvm ]]; then
  source /opt/homebrew/opt/nvm/etc/bash_completion.d/nvm
elif [[ -s /usr/local/opt/nvm/etc/bash_completion.d/nvm ]]; then
  source /usr/local/opt/nvm/etc/bash_completion.d/nvm
fi

export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
  ":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac

autoload -U +X bashcompinit && bashcompinit
if [[ -x /opt/homebrew/bin/terraform ]]; then
  complete -o nospace -C /opt/homebrew/bin/terraform terraform
elif [[ -x /usr/local/bin/terraform ]]; then
  complete -o nospace -C /usr/local/bin/terraform terraform
fi
