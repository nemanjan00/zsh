# Settings

export TERM="xterm-256color"

export DOCKER_BUILDKIT=1

unsetopt BG_NICE

# Over SSH, neutralize dbus so nothing tries to autolaunch a session bus
if [ -n "$SSH_CONNECTION" ]; then
	export DBUS_SESSION_BUS_ADDRESS=/dev/null
fi

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

bindkey "^J" down-line-or-beginning-search
bindkey "^K" up-line-or-beginning-search
