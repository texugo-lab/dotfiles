command -v pkgit >/dev/null    || git clone -q https://git.symlinx.net/pkgit '~/pkgit'; #
command -v pkgit >/dev/null    || cd ~/pkgit; #
command -v pkgit >/dev/null    || make; #
command -v pkgit >/dev/null    || cd -; #
command -v pkgit >/dev/null    || sleep 3; #
command -v pkgit >/dev/null    || mv "$HOME/pkgit/pkgit" "$HOME/pkgitB"; #
command -v pkgit >/dev/null    || rm -rf "$HOME/pkgit"; #
command -v pkgit >/dev/null    || sudo mv "$HOME/pkgitB" "/usr/local/bin/pkgit"; #
command -v starship >/dev/null || cargo install starship --locked; #
command -v bat >/dev/null      || cargo install bat --locked; #
command -v tldr >/dev/null     || cargo install tlrc --locked; #
command -v tv >/dev/null       || cargo install television --locked; #
command -v zoxide >/dev/null   || cargo install zoxide --locked; #
command -v fzf >/dev/null      || git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf; #
command -v fzf >/dev/null      || ~/.fzf/install; #
