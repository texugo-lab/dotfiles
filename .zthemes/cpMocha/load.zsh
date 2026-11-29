THEME_LOCATION="$(dirname $0)/"
export LS_COLORS="$(vivid generate catppuccin-mocha)"
export BAT_THEME="Catppuccin Mocha"
source "${THEME_LOCATION}fzf.zsh"
source "${THEME_LOCATION}zsh-sh.zsh"

export red="[38;2;243;139;168m"
export green="[38;2;166;227;161m"
export yellow="[38;2;249;226;175m"
export blue="[38;2;137;180;250m"
export magenta="[38;2;203;166;247m"
export cyan="[38;2;137;220;235m"
export white="[38;2;205;214;244m"

export bluex="#89b4fa"
export yellowx="#f9e2af"
export greenx="#a6e3a1"
export blackx="#313244"
export redx="#f38ba8"
export pinkx="#cba6f7"
export grayx="#585b70"

toml set ~/.config/starship/conf.toml palettes.theme.blue '#89b4fa' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.yellow '#f9e2af' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.green '#a6e3a1' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.black '#313244' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.red '#f38ba8' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.pink '#cba6f7' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.gray '#585b70' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
