# Skróty przeniesione z grixu/dotfiles.
alias copyssh='_dotfiles_copy < "$HOME/.ssh/id_ed25519.pub"'
alias reloadshell='source "$HOME/.zshrc"'
alias flushdns='sudo resolvectl flush-caches'
if (( $+commands[eza] )); then
    alias ll='eza -Ahlo --color --group-directories-first'
    alias ls='eza'
else
    alias ll='command ls -Ahlo --color=auto --group-directories-first'
fi
alias llo='command ls -AhlFo --color=auto --group-directories-first'
alias shrug='print -r -- "¯\_(ツ)_/¯" | _dotfiles_copy'
alias c='clear'

alias python='python3'
alias pip='pip3'
alias dotfiles='cd "$DOTFILES"'
alias library='cd "${XDG_DATA_HOME:-$HOME/.local/share}"'

alias gst='git status'
alias gb='git branch'
alias gl='git log --oneline --decorate --color'
alias amend='git add . && git commit --amend --no-edit'
alias gcn='git commit --no-verify -m'
alias diff='git diff'
alias force='git push --force'
alias nuke='git clean -df && git reset --hard'
alias clean='git clean -fd'
alias pop='git stash pop'
alias pull='git pull'
alias push='git push'
alias resolve='git add . && git commit --no-edit'
alias stash='git stash -u'
alias unstage='git restore --staged .'
alias wip='git add . && git commit -m wip'
alias b='git branch --show-current | _dotfiles_copy'

if (( $+commands[bat] )); then
    alias cat='bat'
elif (( $+commands[batcat] )); then
    alias cat='batcat'
fi
