# Nav
alias ls="ls --color"
alias k="exa -lah --git --icons"

# Git
alias add="git add"
alias commit="git commit"
#alias commit="git commit -S"
alias push="git push"
alias push-all="git remote | xargs -L1 git push"

# Search
alias f="find"
alias g="grep --line-buffered"
alias ag="rg"

# mpv audio only
alias mpva="mpv --no-video"

# web services
alias wttr="curl https://wttr.in/Belgrade"

# sync
alias s="~/.i3/sync.sh"

# fucking
alias fucking="sudo"

alias less="less -r"

# IDE
alias docker-dev='docker run -ti -eTERM=xterm-256color -v$(pwd):/work/project nemanjan00/dev zsh -ic "cd project ; tmux"'
alias vim="nvim"
alias v="nvim"

# Cat
alias ccat='pygmentize -g'

alias ccomit="claude -p 'Commit and push unstaged changes'"

# tmux        attach to the zellij session named after the current directory, creating it if needed
# tmux at     pick a zellij session from a list (attaches directly if there is only one)
# tmux ...    anything else is passed to zellij (tmux ls)
# Without zellij installed this is the real tmux; "command tmux" always is
tmux() {
  local name
  if (( ! $+commands[zellij] )); then
    command tmux "$@"
  elif [[ $1 == at ]]; then
    name=$(zellij list-sessions -n 2>/dev/null | grep '\[Created' | fzf --tac --select-1 --exit-0 --height 40% --reverse --query "$2")
    [[ -n $name ]] && zellij attach "${name%% \[Created*}"
  elif (( $# )); then
    zellij "$@"
  else
    name=${PWD:t}
    name=${name//[^[:alnum:]._-]/-}
    zellij attach --create "${name:-root}"
  fi
}
