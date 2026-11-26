# Shell Configuration

Shell configuration files (bash, zsh, etc.).

## Files

- `init.bash` - Shared setup for interactive Bash: PATH, mise, history,
  completions
- `fzf.bash` - fzf setup, loaded by `init.bash`

## fzf

The tools come from mise. Run `mise install` after `./install.sh`.

| Command | Function |
|---|---|
| `Ctrl-R` | Search the history |
| `Ctrl-T` | Insert a file path |
| `Alt-C` | Go to a subdirectory |
| `Alt-J` | Insert a jj change ID |
| `fe [query]` | Select files and edit them |
| `rge <pattern>` | Search in files and edit at that line |
| `jjf [rev]` | Examine the changed files of a revision |
| `pj [query]` | Go to a jj repository below `$PROJECTS_DIR` |

`install.sh` adds one line to `~/.bashrc` to load `init.bash`. `~/.bashrc`
itself stays local. Put machine-specific settings there.

The history is in `~/.bash_history_long`. On the first run, `install.sh` copies
`~/.bash_history` into it.

If you add the files below, `install.sh` links them and **replaces** the local
file:

- `bashrc` -> `~/.bashrc`
- `zshrc` -> `~/.zshrc`
