# shellcheck shell=bash
# Shared setup for interactive Bash. install.sh loads this file from ~/.bashrc.
# Keep machine-specific settings in ~/.bashrc.

if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
    export PATH="$HOME/.local/bin:$PATH"
fi

# Activate mise first: it puts the tools used below into PATH
if command -v mise >/dev/null; then
    eval "$(mise activate bash)"
fi

# History
# A separate file, because the default ~/.bashrc truncates ~/.bash_history
HISTFILE="$HOME/.bash_history_long"
HISTSIZE=100000
HISTFILESIZE=200000
HISTCONTROL=ignoreboth:erasedups
shopt -s histappend
# Save each command immediately, so that new terminals can find it
if [[ ${PROMPT_COMMAND-} != *"history -a"* ]]; then
    PROMPT_COMMAND="${PROMPT_COMMAND:+$PROMPT_COMMAND; }history -a"
fi

# Completions
if command -v jj >/dev/null; then
    # shellcheck source=/dev/null
    source <(COMPLETE=bash jj)
fi
if command -v jgl >/dev/null; then
    # shellcheck source=/dev/null
    source <(jgl completions bash)
fi
if command -v jip >/dev/null; then
    # shellcheck source=/dev/null
    source <(jip completion bash)
fi

if command -v fzf >/dev/null; then
    # shellcheck source=/dev/null
    source "$HOME/dotfiles/shell/fzf.bash"
fi
