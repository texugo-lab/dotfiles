THEME_LOCATION="$(dirname $0)/"
export LS_COLORS="$(vivid generate tokyonight-storm)"
source "${THEME_LOCATION}fzf.zsh"
source "${THEME_LOCATION}zsh-sh.zsh"

export red="[38;2;247;118;142m"
export green="[38;2;158;206;106m"
export yellow="[38;2;224;175;104m"
export blue="[38;2;122;162;247m"
export magenta="[38;2;187;154;247m"
export cyan="[38;2;125;207;255m"
export white="[38;2;169;177;214m"

export bluex="#7aa2f7"
export yellowx="#e0af68"
export greenx="#9ece6a"
export blackx="#565f89"
export redx="#f7768e"
export pinkx="#bb9af7"
export grayx="#9aa5ce"

toml set ~/.config/starship/conf.toml palettes.theme.blue '#7aa2f7' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.yellow '#e0af68' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.green '#9ece6a' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.black '#565f89' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.red '#f7768e' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.pink '#bb9af7' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
toml set ~/.config/starship/conf.toml palettes.theme.gray '#9aa5ce' > ~/.config/starship.toml
cat ~/.config/starship.toml > ~/.config/starship/conf.toml
