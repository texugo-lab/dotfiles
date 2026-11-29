THEME_LOCATION="$(dirname $0)/"
export LS_COLORS="$(vivid generate catppuccin-frappe)"
export BAT_THEME="Catppuccin Frappe"
source "${THEME_LOCATION}fzf.zsh"
source "${THEME_LOCATION}zsh-sh.zsh"

export red="[38;2;231;130;132m"
export green="[38;2;166;209;137m"
export yellow="[38;2;229;20;144m"
export blue="[38;2;140;170;238m"
export magenta="[38;2;202;158;230m"
export cyan="[38;2;153;209;219m"
export white="[38;2;198;208;245m"

export redx="#e78284"
export bluex="#8caaee"
export greenx="#a6d189"
export yellowx="#e5c890"
export blackx="#414559"
export pinkx="#ca9ee6"
export grayx="#626880"

toml set ~/.config/starship/conf.toml palettes.theme.blue '#8caaee' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.yellow '#e5c890' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.green '#a6d189' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.black '#414559' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.red '#e78284' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.pink '#ca9ee6' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.gray '#626880' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
