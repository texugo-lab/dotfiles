THEME_LOCATION="$(dirname $0)/"
export LS_COLORS="$(vivid generate dracula)"
export BAT_THEME="Dracula"
source "${THEME_LOCATION}fzf.zsh"
source "${THEME_LOCATION}zsh-sh.zsh"

export red="[38;2;255;85;85m"
export green="[38;2;80;250;123m"
export yellow="[38;2;241;250;140m"
export blue="[38;2;102;192;255m"
export magenta="[38;2;198;160;246m"
export cyan="[38;2;139;233;253m"
export white="[38;2;248;248;242m"

export bluex="#8BE9FD"
export yellowx="#F1FA8C"
export greenx="#50FA7B"
export blackx="#21222C"
export redx="#FF5555"
export pinkx="#FF79C6"
export grayx="#6272A4"

toml set ~/.config/starship/conf.toml palettes.theme.blue '#8BE9FD' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.yellow '#F1FA8C' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.green '#50FA7B' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.black '#21222C' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.red '#FF5555' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.pink '#FF79C6' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.gray '#6272A4' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
