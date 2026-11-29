THEME_LOCATION="$(dirname $0)/"
export LS_COLORS="$(vivid generate nord)"
export BAT_THEME="Nord"
source "${THEME_LOCATION}fzf.zsh"
source "${THEME_LOCATION}zsh-sh.zsh"

export red="[38;2;191;97;106m"
export green="[38;2;163;190;140m"
export yellow="[38;2;235;203;139m"
export blue="[38;2;94;129;172m"
export magenta="[38;2;180;142;173m"
export cyan="[38;2;136;192;208m"
export white="[38;2;236;239;244m"

export bluex="#5e81ac"
export yellowx="#ebcb8b"
export greenx="#a3be8c"
export blackx="#3b4252"
export redx="#bf616a"
export pinkx="#b48ead"
export grayx="#4c566a"

toml set ~/.config/starship/conf.toml palettes.theme.blue '#5e81ac' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.yellow '#ebcb8b' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.green '#a3be8c' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.black '#3b4252' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.red '#bf616a' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.pink '#b48ead' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.gray '#4c566a' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
