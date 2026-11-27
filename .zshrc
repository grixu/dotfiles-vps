export DOTFILES="${${(%):-%N}:A:h}"
export ZSH="$HOME/.oh-my-zsh"
ZSH_CUSTOM="$DOTFILES"
ZSH_THEME=robbyrussell
plugins=(git)

if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
    source "$ZSH/oh-my-zsh.sh"
else
    for config in "$DOTFILES"/*.zsh(N); do
        source "$config"
    done
    unset config
fi
[[ ! -r "$DOTFILES/secrets.sh" ]] || source "$DOTFILES/secrets.sh"
[[ ! -r "$DOTFILES/local.zshrc" ]] || source "$DOTFILES/local.zshrc"
