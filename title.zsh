# Terminal title

autoload -Uz add-zsh-hook

if [[ -n $ZELLIJ ]]; then
	# Shown in the zellij status line, so keep it to the program name
	function _set_term_title_precmd { print -n "\e]0;zsh\a" }
	function _set_term_title_preexec { print -rn -- $'\e]0;'"${1%%[[:space:]]*}"$'\a' }
else
	function _set_term_title_precmd { print -Pn "\e]0;%n@%m: %~\a" }
	function _set_term_title_preexec { print -Pn "\e]0;%n@%m: $1\a" }
fi

add-zsh-hook precmd _set_term_title_precmd
add-zsh-hook preexec _set_term_title_preexec
