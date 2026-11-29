THEME_LOCATION="$(dirname $0)/"
export LS_COLORS="$(vivid generate tokyonight-day)"
source "${THEME_LOCATION}fzf.zsh"
source "${THEME_LOCATION}zsh-sh.zsh"

export red="[38;2;247;118;142m"
export green="[38;2;158;206;106m"
export yellow="[38;2;224;175;104m"
export blue="[38;2;122;162;247m"
export magenta="[38;2;187;154;247m"
export cyan="[38;2;125;207;255m"
export white="[38;2;169;177;214m"

export bluex="#2959aa"
export yellowx="#8f5e15"
export greenx="#385f0d"
export blackx="#6c6e75"
export redx="#8c4351"
export pinkx="#6c6e75"
export grayx="#40434f"

toml set ~/.config/starship/conf.toml palettes.theme.blue '#2959aa' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.yellow '#8f5e15' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.green '#385f0d' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.black '#6c6e75' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.red '#8c4351' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.pink '#6c6e75' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.gray '#40434f' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
