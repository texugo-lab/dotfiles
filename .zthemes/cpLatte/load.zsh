THEME_LOCATION="$(dirname $0)/"
export LS_COLORS="$(vivid generate catppuccin-latte)"
export BAT_THEME="Catppuccin Latte"
source "${THEME_LOCATION}fzf.zsh"
source "${THEME_LOCATION}zsh-sh.zsh"

export red="[38;2;210;15;57m"
export green="[38;2;64;160;43m"
export yellow="[38;2;223;142;29m"
export blue="[38;2;30;102;245m"
export magenta="[38;2;198;160;246m"
export cyan="[38;2;4;165;229m"
export white="[38;2;76;79;105m"

export redx="#d20f39"
export bluex="#1e66f5"
export greenx="#40a02b"
export yellowx="#df8e1d"
export blackx="#ccd0da"
export pinkx="#8839ef"
export grayx="#acb0be"

toml set ~/.config/starship/conf.toml palettes.theme.blue '#1e66f5' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.yellow '#df8e1d' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.green '#40a02b' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.black '#ccd0da' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.red '#d20f39' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.pink '#8839ef' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.gray '#acb0be' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
