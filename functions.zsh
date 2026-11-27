_dotfiles_copy() {
    if [[ -n "$WAYLAND_DISPLAY" ]] && (( $+commands[wl-copy] )); then
        command wl-copy
    elif [[ -n "$DISPLAY" ]] && (( $+commands[xclip] )); then
        command xclip -selection clipboard
    elif [[ -w /dev/tty ]] && : 2>/dev/null >/dev/tty; then
        local encoded
        encoded=$(command base64 -w 0) || return
        printf '\033]52;c;%s\a' "$encoded" >/dev/tty
    else
        print -u2 'Schowek wymaga terminala z OSC 52 lub sesji graficznej.'
        return 1
    fi
}

_dotfiles_editor() {
    local editor=$1
    shift
    if ! (( $+commands[$editor] )); then
        print -u2 -- "Brak polecenia $editor w PATH."
        return 127
    fi
    if (( $# == 0 )); then
        set -- "$PWD"
    fi
    command "$editor" "$@"
}

_dotfiles_backpass() {
    local token=${CLAUDE_CODE_OAUTH_TOKEN:-}
    if [[ -n "${BACKPASS_TOKEN_OP_REF:-}" ]]; then
        token=$(command op read "$BACKPASS_TOKEN_OP_REF") || return
    fi
    CLAUDE_CODE_EXECUTABLE="$HOME/.local/bin/claude" \
    CLAUDE_CONFIG_DIR="$HOME/.ccs/shared/context-groups/mg" \
    CLAUDE_CODE_OAUTH_TOKEN="$token" \
        command backpass --analysis-agent claude --analysis-model claude-sonnet-5-5 \
            --analysis-effort medium --synthesis-agent claude \
            --synthesis-model claude-opus-5-5 --synthesis-effort high "$@"
}

_cc_run_in_tab() {
    local runner=$1
    shift

    local -a args
    local arg
    for arg in "$@"; do
        arg=${arg/#—/--}
        args+=( "${arg/#–/--}" )
    done
    # Accept the optional session name used by the original macOS shortcuts.
    # Herdr owns the tab and its name.
    if (( ${#args} )) && [[ ${args[1]} != -* ]]; then
        shift args
    fi
    "$runner" "${args[@]}"
}

_cc_ccs_jev() {
    local -a settings
    if [[ -n "${TYPESAFE_API_KEY:-}" ]]; then
        local json
        json=$(command node -p 'JSON.stringify({pluginConfigs:{"jev-skill-suggestion@skills-dir":{options:{typesafeApiKey:process.env.TYPESAFE_API_KEY}}}})') || return
        settings=(--settings "$json")
    fi
    command ccs "$@" "${settings[@]}"
}

_cc_run_work() {
    _cc_ccs_jev work --dangerously-skip-permissions "$@"
}

_cc_ccs_work2() {
    local token=${CLAUDE_CODE_OAUTH_TOKEN:-}
    if [[ -n "${CCS_WORK2_TOKEN_OP_REF:-}" ]]; then
        token=$(command op read "$CCS_WORK2_TOKEN_OP_REF") || return
    fi
    CLAUDE_CODE_OAUTH_TOKEN="$token" _cc_ccs_jev work2 --dangerously-skip-permissions "$@"
}

_cc_run_personal() {
    _cc_ccs_jev personal --dangerously-skip-permissions "$@"
}

_cc_run_mm() {
    command ccs mm --dangerously-skip-permissions "$@"
}

_cc_run_zai() {
    command ccs zai --dangerously-skip-permissions "$@"
}

_cc_run_codex() {
    command codex --no-daemon --yolo "$@"
}

function ccw { _cc_run_in_tab _cc_run_work "$@" }
function ccw2 { _cc_run_in_tab _cc_ccs_work2 "$@" }
function ccp { _cc_run_in_tab _cc_run_personal "$@" }
function ccm { _cc_run_in_tab _cc_run_mm "$@" }
function ccz { _cc_run_in_tab _cc_run_zai "$@" }
function cx { _cc_run_in_tab _cc_run_codex "$@" }

function rc {
    command hc attach "$@"
}

function ccsync {
    local file
    local -a tracked
    while IFS= read -r -d '' file; do
        tracked+=( "$file" )
    done < <(command git -C "$DOTFILES" ls-files -z -- claude/)
    if (( ${#tracked} == 0 )); then
        print -u2 'Dodaj do Git pliki w ~/.dotfiles/claude/, które chcesz synchronizować.'
        return 1
    fi
    for file in "${tracked[@]}"; do
        if [[ -f "$HOME/.$file" ]]; then
            command cp -- "$HOME/.$file" "$DOTFILES/$file" || return
        else
            print -u2 -- "Brak w katalogu domowym: .$file"
        fi
    done
    command git -C "$DOTFILES" status --short -- claude/
}
