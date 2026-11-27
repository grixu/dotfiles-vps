typeset -U path
export PNPM_HOME="${PNPM_HOME:-$HOME/.local/share/pnpm}"
path=(
    "$DOTFILES/bin"
    "$HOME/.local/bin"
    "$PNPM_HOME/bin"
    "$PNPM_HOME"
    "$HOME/.composer/vendor/bin"
    "$HOME/.config/composer/vendor/bin"
    "$HOME/.cargo/bin"
    "$HOME/.node/bin"
    "${path[@]}"
)
export PATH
export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
[[ ! -s "$NVM_DIR/nvm.sh" ]] || source "$NVM_DIR/nvm.sh"
[[ ! -s "$NVM_DIR/bash_completion" ]] || source "$NVM_DIR/bash_completion"
