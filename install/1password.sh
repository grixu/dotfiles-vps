#!/usr/bin/env bash
set -euo pipefail

if [[ $(dpkg-query -W -f='${Status}' 1password-cli 2>/dev/null) == 'install ok installed' ]]; then
  exit 0
fi

tmp_dir=$(mktemp -d)
trap 'rm -rf -- "$tmp_dir"' EXIT

base_url=https://downloads.1password.com/linux
policy_id=AC2D62742012EA22
archive_keyring=/usr/share/keyrings/1password-archive-keyring.gpg
arch=$(dpkg --print-architecture)

curl -fsSL "$base_url/keys/1password.asc" -o "$tmp_dir/1password.asc"
curl -fsSL "$base_url/debian/debsig/1password.pol" -o "$tmp_dir/1password.pol"
gpg --batch --dearmor --output "$tmp_dir/1password.gpg" "$tmp_dir/1password.asc"
printf 'deb [arch=%s signed-by=%s] %s/debian/%s stable main\n' \
  "$arch" "$archive_keyring" "$base_url" "$arch" > "$tmp_dir/1password.list"

sudo install -Dm644 "$tmp_dir/1password.gpg" "$archive_keyring"
sudo install -Dm644 "$tmp_dir/1password.pol" "/etc/debsig/policies/$policy_id/1password.pol"
sudo install -Dm644 "$tmp_dir/1password.gpg" "/usr/share/debsig/keyrings/$policy_id/debsig.gpg"
sudo install -Dm644 "$tmp_dir/1password.list" /etc/apt/sources.list.d/1password.list
sudo apt-get update
sudo apt-get install -y 1password-cli
