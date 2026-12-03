ZSH_THEME_GIT_PROMPT_PREFIX=" %F{magenta}("
ZSH_THEME_GIT_PROMPT_SUFFIX=")%f"
ZSH_THEME_GIT_PROMPT_DIRTY="%F{red}*%F{magenta}"
ZSH_THEME_GIT_PROMPT_CLEAN=""

PROMPT='%F{cyan}%n@%m%f %F{blue}%~%f$(git_prompt_info)
%(?.%F{green}.%F{red})❯%f '
