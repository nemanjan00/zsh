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

zj() {
  local s=$1
  [[ -z $s ]] && s=$(zellij list-sessions -n 2>/dev/null | grep '\[Created' | grep -v EXITED | tail -1 | sed 's/ \[Created.*//')
  zellij attach --create "${s:-main}"
}
