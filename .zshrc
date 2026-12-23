# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
setopt beep nomatch
unsetopt autocd extendedglob notify
bindkey -v
# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
zstyle :compinstall filename '/home/breno/.zshrc'

autoload -Uz compinit
compinit
# End of lines added by compinstall

source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

eval "$(starship init zsh)"

bindkey '^ ' autosuggest-accept

alias vi="nvim"
alias dot="git --git-dir=$HOME/dotfiles/.git --work-tree=$HOME/dotfiles"
alias open="xdg-open"

mkcd() {
	mkdir -p "$1" && cd "$1"
}

carcd() {
	cargo new "$1" && cd "$1"
}

export PATH="$PATH:/home/breno/.cargo/bin/"

export PATH=$PATH:/home/breno/.spicetify
