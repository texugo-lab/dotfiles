export EDITOR='nvim' # EDITOR
export VISUAL='nvim' # VISUAL

export prompt_on_bottom='false' # 'true' to enable

#  HISTORY
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# TAB COMPLETION
zstyle ":completion:*" matcher-list "m:{a-z}={A-Za-z}"
zstyle ":completion:*" list-colors "${(s.:.)LS_COLORS}"

if [ "$starship" != "on" ]; then
	starship="on"
	eval "$(starship init zsh)"
fi

TRANSIENT_PROMPT="${PROMPT// prompt / prompt --profile transient }"
TRANSIENT_RPROMPT="${PROMPT// prompt / prompt --profile rtransient }"

autoload -Uz add-zle-hook-widget
add-zle-hook-widget zle-line-finish transient-prompt

function transient-prompt() {
    PROMPT="$TRANSIENT_PROMPT" RPROMPT="$TRANSIENT_RPROMPT" zle .reset-prompt
}

if [ "$prompt_on_bottom" = "true" ]; then
	precmd() {
			printf "\e[H\e\e[${LINES}B"
	}
	printf "\e[H\e\e[${LINES}B"
fi

export KEYTIMEOUT=1
export MODE_CURSOR_VIINS="$pinkx bar"
export MODE_CURSOR_REPLACE="$MODE_CURSOR_VIINS $pinkx"
export MODE_CURSOR_VICMD="$pinkx block"
export MODE_CURSOR_SEARCH="$pinkx steady underline"
export MODE_CURSOR_VISUAL="$MODE_CURSOR_VICMD $yellowx steady"
export MODE_CURSOR_VLINE="$MODE_CURSOR_VISUAL $yellowx"

export CC=clang
export CXX=clang++
