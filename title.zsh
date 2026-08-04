# Terminal title

autoload -Uz add-zsh-hook

function _set_term_title_precmd { print -Pn "\e]0;%n@%m: %~\a" }
function _set_term_title_preexec { print -Pn "\e]0;%n@%m: $1\a" }

add-zsh-hook precmd _set_term_title_precmd
add-zsh-hook preexec _set_term_title_preexec
