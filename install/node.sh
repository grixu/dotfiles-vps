#!/usr/bin/env bash
set -eo pipefail
export NVM_DIR="$HOME/.nvm"
if [[ ! -s "$NVM_DIR/nvm.sh" ]]; then
  curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/v0.41.0/install.sh |
    PROFILE=/dev/null bash
fi
source "$NVM_DIR/nvm.sh"
if [[ $(nvm version 26) == N/A ]]; then
  nvm install 26
fi
nvm use 26
if [[ $(nvm version default) != "$(nvm version 26)" ]]; then
  nvm alias default 26
fi

node_bin="$(dirname -- "$(nvm which current)")"
if [[ ! -x "$node_bin/corepack" ]]; then
  npm install --global corepack@0.36.0
fi
if [[ ! -x "$node_bin/pnpm" ]]; then
  "$node_bin/corepack" enable --install-directory "$node_bin"
fi
if [[ $(cd "$HOME" && "$node_bin/pnpm" --version) != 12.23.0 ]]; then
  "$node_bin/corepack" install --global pnpm@12.23.0
fi

export PNPM_HOME="${PNPM_HOME:-$HOME/.local/share/pnpm}"
export PATH="$node_bin:$PNPM_HOME/bin:$PNPM_HOME:$PATH"
if ! command -v ccs >/dev/null; then
  (cd "$HOME" && pnpm add --global @kaitranntt/ccs@8.11.1)
fi
