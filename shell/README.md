# Shell Configuration

Shell configuration files (bash, zsh, etc.).

## Files

- `init.bash` - Shared setup for interactive Bash: PATH, mise, history,
  completions

`install.sh` adds one line to `~/.bashrc` to load `init.bash`. `~/.bashrc`
itself stays local. Put machine-specific settings there.

The history is in `~/.bash_history_long`. On the first run, `install.sh` copies
`~/.bash_history` into it.

If you add the files below, `install.sh` links them and **replaces** the local
file:

- `bashrc` -> `~/.bashrc`
- `zshrc` -> `~/.zshrc`
