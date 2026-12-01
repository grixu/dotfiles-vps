# Dotfiles na Ubuntu 24.04

Umieść repozytorium w `~/.dotfiles` i uruchom jako docelowy użytkownik z dostępem do `sudo`.

```sh
bash ~/.dotfiles/fresh.sh
```

Skrypt instaluje pakiety systemowe, GitHub CLI, 1Password CLI, Oh My Zsh, NVM z Node.js 26, Corepack, pnpm, CCS, Claude Code, Codex oraz Herdr Core (`hc`). Podpina też `~/.zshrc` z aliasami i funkcjami dla kart Herdr. W razie potrzeby robi kopię poprzedniego `~/.zshrc`. Samą konfigurację powłoki można podpiąć poleceniem `bash ~/.dotfiles/fresh.sh --shell-only`.

Katalog `bin/` trafia do `PATH` i zawiera `wt <nazwa> [gałąź]`, które tworzy worktree obok repozytorium i kopiuje do niego lokalne pliki, oraz `wt-clean`, które pozwala interaktywnie wybrać worktree do usunięcia.

Po instalacji otwórz kartę z Zsh. Na nowym koncie skonfiguruj tożsamość Git i zaloguj się do usług, z których korzystasz.

```sh
git config --global user.name 'Imię i nazwisko'
git config --global user.email 'adres@example.com'
gh auth login
```

Zaloguj się również w Codex i skonfiguruj dostęp do 1Password, jeśli korzystasz z odczytu sekretów przez `op`. W CCS możesz odtworzyć profil Claude poleceniem `ccs auth create personal`, a profile API poleceniami `ccs api create --preset glm`, `ccs api create --preset mm` i `ccs api create --preset zai`. Podaj poświadczenia podczas konfiguracji. Lokalne zmienne i odwołania do sekretów można umieścić w ignorowanym przez Git pliku `~/.dotfiles/secrets.sh`.
