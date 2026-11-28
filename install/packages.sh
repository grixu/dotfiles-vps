#!/usr/bin/env bash
set -e
missing=()
for package in ca-certificates curl git gh gpg zsh libatomic1 eza bat; do
  if [[ $(dpkg-query -W -f='${Status}' "$package" 2>/dev/null) != 'install ok installed' ]]; then
    missing+=("$package")
  fi
done
if (( ${#missing[@]} )); then
  sudo apt-get update
  sudo apt-get install -y "${missing[@]}"
fi
