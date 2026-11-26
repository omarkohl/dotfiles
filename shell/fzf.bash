# shellcheck shell=bash
# fzf settings, key bindings and functions. Loaded by init.bash.
# Needs fzf, fd, ripgrep and bat (see config/mise/config.toml).

# Ctrl-R, Ctrl-T, Alt-C and ** completion. fzf before 0.48 has no --bash option.
_fzf_setup=$(fzf --bash 2>/dev/null) || return 0
eval "$_fzf_setup"
unset _fzf_setup

if command -v fd >/dev/null; then
    export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git --exclude .jj'
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
    export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git --exclude .jj'
fi
export FZF_CTRL_T_OPTS="--preview 'bat --color=always --line-range :200 {}'"

# Alt-J: select a jj change and insert its ID at the cursor
__fzf_jj_rev() {
    local id
    id=$(jj log --no-graph -T 'change_id.shortest(8) ++ " " ++ description.first_line() ++ " " ++ bookmarks ++ "\n"' |
        fzf --height 80% --preview 'jj show --color=always {1}' | awk '{print $1}')
    READLINE_LINE="${READLINE_LINE:0:READLINE_POINT}$id${READLINE_LINE:READLINE_POINT}"
    READLINE_POINT=$((READLINE_POINT + ${#id}))
}
bind -x '"\ej": __fzf_jj_rev'

# jjf [rev]: examine the changed files of a revision, press Enter to edit one
jjf() {
    # The preview gets the revision through the environment to keep quotes intact
    # shellcheck disable=SC2016  # fzf expands the preview command later
    jj diff -r "${1:-@}" --name-only |
        JJF_REV="${1:-@}" fzf \
            --preview 'f={}; jj diff -r "$JJF_REV" --color=always "file:\"$f\""' \
            --bind 'enter:become(vim {})'
}

# pj [query]: go to a jj repository below $PROJECTS_DIR (default ~/Projects)
pj() {
    local dir
    dir=$(find "${PROJECTS_DIR:-$HOME/Projects}" -maxdepth 3 -name .jj -printf '%h\n' |
        fzf --query="$*" --select-1) && cd "$dir" || return
}

# fe [query]: select files (Tab selects more than one), then edit them
fe() {
    local out files
    out=$(fzf --multi --query="$*" --select-1 --exit-0 \
        --preview 'bat --color=always {}') || return
    mapfile -t files <<<"$out"
    history -s "vim ${files[*]@Q}" # Ctrl-R can find this command later
    vim "${files[@]}"
}

# rge <pattern>: search in files, then open the file at the selected line
rge() {
    if [ $# -eq 0 ]; then
        echo "usage: rge <pattern>" >&2
        return 1
    fi
    rg --line-number --no-heading --color=always --smart-case -- "$*" |
        fzf --ansi --delimiter : \
            --preview 'bat --color=always --highlight-line {2} {1}' \
            --preview-window '+{2}/2' \
            --bind 'enter:become(vim +{2} {1})'
}
