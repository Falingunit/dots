# Created by newuser for 5.9.2
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000

# PROMPT='%F{green}%n@%m%f:%F{blue}%~%f%# '
PS1='%F{blue}%~ %(?.%F{green}.%F{red})%#%f '

setopt HIST_IGNORE_DUPS
setopt AUTO_CD

export EDITOR=nano
export VISUAL=nano

export PATH="$PATH:$HOME/.spicetify"

export PYENV_ROOT="$HOME/.pyenv"
[[ -d "$PYENV_ROOT/bin" ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"

source /usr/share/zsh/plugins/zsh-autocomplete/zsh-autocomplete.plugin.zsh
PATH="$PATH:$HOME/.dotnet/tools"
export PATH=$PATH:$HOME/.platformio/penv/bin

# Keep this last.
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Word editor bindings
bindkey '^[[3~' delete-char		#Delete characters
bindkey '^[[1;5D' backward-word		#Move backward by word
bindkey '^[[1;5C' forward-word		#Move forward by word
bindkey '^H' backward-kill-word		#Backspace by word
bindkey '^[[3;5~' kill-word		#Delete by word
bindkey '^[[1;6D' beginning-of-line	#Move backward by word
bindkey '^[[1;6C' end-of-line		#Move forward by word
bindkey -M menuselect '^[[D' .backward-char '^[OD' .backward-char	#For history menu nav
bindkey -M menuselect '^[[C' .forward-char  '^[OC' .forward-char	#same

alias c="clear"
alias ff="fastfetch"

alias u="yay -Syu"
alias i="yay -S"
alias r="yay -R"

[[ "$TERM" == "xterm-kitty" ]] && alias ssh="TERM=xterm-256color ssh"

function y() {
	local tmp cwd; tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
	command rm -f -- "$tmp"
}

alias tlproj="cd /home/falingunit/Projects/esp/esp-idf && . ./export.sh && cd ./examples/firmware/"

