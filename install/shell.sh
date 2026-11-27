#!/usr/bin/env bash
set -e
if [[ ! -s "$HOME/.oh-my-zsh/oh-my-zsh.sh" ]]; then
  git clone --depth 1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
fi
