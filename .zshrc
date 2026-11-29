# Get current host IP
export HOST_IP=$(ipconfig.exe | grep "Endereço IPv4" | awk '{print $NF}' | head -n 1)

# Configure PulseAudio Server
export PULSE_SERVER=tcp:$HOST_IP

source "$HOME/.zscripts/file.zsh"
zAddFile "$HOME/.zscripts/alias.zsh"
zAddFile "$HOME/.zscripts/path.zsh"
zAddFile "$HOME/.zscripts/functions.zsh"
zAddFile "$HOME/.zscripts/plugins.zsh"
zAddFile "$HOME/.zscripts/bindings.zsh"

zPlugin loadAll

function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}
alias yazi="y"

zAddFile ~/.fzf.zsh
eval "$(tv init zsh)"
eval "$(zoxide init zsh)"

eval "$(atuin init zsh)"

zAddFile "$HOME/.zscripts/dependencies.zsh"
zAddFile "$HOME/.zscripts/config.zsh"
zAddFile "$HOME/.zscripts/themes.zsh"
zAddFile "$HOME/.zscripts/config.zsh"

zAddFile "$HOME/.zscripts/header.zsh"
$HEADER_COMMAND
