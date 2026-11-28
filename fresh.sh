#!/usr/bin/env bash
set -eo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
export DOTFILES="$PWD"
export PATH="$HOME/.local/bin:$PATH"

case "${1:-}" in
  --help|-h)
    printf 'Użycie: %s [--shell-only]\n' "$0"
    exit 0
    ;;
  --shell-only) exec bash install/config.sh ;;
  '') ;;
  *) printf 'Nieznana opcja: %s\n' "$1" >&2; exit 2 ;;
esac

if [[ $(id -u) == 0 ]]; then
  printf 'Uruchom jako użytkownik, którego katalog domowy konfigurujesz.\n' >&2
  exit 1
fi

source /etc/os-release
if [[ "$ID" != ubuntu || "$VERSION_ID" != 24.04 ]]; then
  printf 'Instalator pakietów jest przygotowany dla Ubuntu 24.04.\n' >&2
  exit 1
fi

for module in packages 1password shell node agents config; do
  printf '\n== %s ==\n' "$module"
  bash "install/$module.sh"
done
