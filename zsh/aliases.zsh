alias reload='exec zsh'

mkcd() {
  mkdir -p -- "$1" && cd -- "$1"
}

alias p='pnpm'
alias pi='pnpm install'
alias pd='pnpm dev'
alias pb='pnpm build'
alias pt='pnpm test'
alias pl='pnpm lint'
alias pr='pnpm run'

alias tf='terraform'
alias tfi='terraform init'
alias tfp='terraform plan'
alias tfa='terraform apply'
alias tfv='terraform validate'
alias tff='terraform fmt'
