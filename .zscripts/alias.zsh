alias ls="ls --color --group-directories-first"
alias la="ls -A"
alias lh="la -lh"
alias lv="la -1"
autoload zmv
alias src='source $HOME/.zshrc'
alias batp="bat -p -n --paging=never --color=always"
alias tm="tmuxifier"
alias n="nvim +'tab ba' +'tabfirst'"

function history_reset() {
	rm -rf $HISTFILE
	touch $HISTFILE
}
