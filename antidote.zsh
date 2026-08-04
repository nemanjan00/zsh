if [ ! -d "$HOME/.antidote" ]; then
	git clone --depth=1 https://github.com/mattmc3/antidote.git "$HOME/.antidote"
fi

source "$HOME/.antidote/antidote.zsh"

# Regenerate the static plugin file when the bundle list changes
if [[ ! -f "$HOME/.zsh_plugins.zsh" || "$HOME/.zsh/plugins.txt" -nt "$HOME/.zsh_plugins.zsh" ]]; then
	antidote bundle < "$HOME/.zsh/plugins.txt" > "$HOME/.zsh_plugins.zsh"
fi

source "$HOME/.zsh_plugins.zsh"

autoload -Uz compinit && compinit
