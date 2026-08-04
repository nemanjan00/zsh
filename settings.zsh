# Settings

export TERM="xterm-256color"

export DOCKER_BUILDKIT=1

unsetopt BG_NICE

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

bindkey "^J" down-line-or-beginning-search
bindkey "^K" up-line-or-beginning-search
