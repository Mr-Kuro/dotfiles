# dotfiles

On a new Mac:

```sh
git clone <this-repo-url> ~/dotfiles
zsh ~/dotfiles/bootstrap.sh
exec zsh
```

`bootstrap.sh` installs Homebrew packages (nvm, terraform), Oh My Zsh, and the extra plugins, then symlinks `~/.zshrc` to this repo. An existing `~/.zshrc` that is not already a symlink is moved to `~/.zshrc.bak`.

## Shell

`.zshrc` loads Oh My Zsh (`git`, `node`, `docker`, `docker-compose`) and then:

- `zsh/tools.zsh` — PATH, nvm, pnpm, terraform completion
- `zsh/completions.zsh` — menu and case-insensitive completion
- `zsh/aliases.zsh` — pnpm and terraform shortcuts, `mkcd`, `reload`
- `zsh/prompt.zsh` — two-line prompt

After that it loads `zsh-autosuggestions` (Right Arrow accepts the suggestion) and `zsh-syntax-highlighting`.

```text
user@host ~/path (main*)
❯
```

`❯` is green after a successful command and red after a failure. A dirty git tree shows a red `*`.

Git, Docker, and Compose aliases come from the Oh My Zsh plugins (`gst`, `gco`, `dps`, `dcup`, `dcdn`, `dclf`, …). Extra aliases: `p` / `pi` / `pd` / `pb` / `pt` / `pl` / `pr` for pnpm, and `tf` / `tfi` / `tfp` / `tfa` / `tfv` / `tff` for terraform.

Install Docker Desktop separately.
