THEME_LOCATION="$(dirname $0)/"
export LS_COLORS="$(vivid generate catppuccin-macchiato)"
export BAT_THEME="Catppuccin Macchiato"
source "${THEME_LOCATION}fzf.zsh"
source "${THEME_LOCATION}zsh-sh.zsh"

export red="[38;2;237;135;150m"
export green="[38;2;166;218;149m"
export yellow="[38;2;238;212;159m"
export blue="[38;2;138;173;244m"
export magenta="[38;2;198;160;246m"
export cyan="[38;2;145;215;227m"
export white="[38;2;202;211;245m"

export bluex="#8aadf4"
export yellowx="#eed49f"
export greenx="#a6da95"
export blackx="#363a4f"
export redx="#ed8796"
export pinkx="#c6a0f6"
export grayx="#5b6078"

toml set ~/.config/starship/conf.toml palettes.theme.blue '#8aadf4' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.yellow '#eed49f' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.green '#a6da95' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.black '#363a4f' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.red '#ed8796' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.pink '#c6a0f6' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.gray '#5b6078' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
