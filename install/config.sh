#!/usr/bin/env bash
set -e
root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
target="$root/.zshrc"
rc="$HOME/.zshrc"
if [[ $(readlink -- "$rc" 2>/dev/null || true) == "$target" ]]; then
  exit 0
fi
if [[ -e "$rc" || -L "$rc" ]]; then
  backup=$(mktemp "$HOME/.zshrc.backup.XXXXXXXX")
  if ! cp -P --remove-destination -- "$rc" "$backup"; then
    exit 1
  fi
  printf 'Kopia poprzedniego ~/.zshrc: %s\n' "$backup"
fi
ln -sfnT -- "$target" "$rc"
