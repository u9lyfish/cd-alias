# cd-alias

A tiny [Prezto](https://github.com/sorin-ionescu/prezto) module for managing a
flat directory of symlinks to your frequently visited paths — and jumping to
them by short name.

## Functions

| Function       | What it does                                                       |
| -------------- | ------------------------------------------------------------------ |
| `cda <name>`   | `cd` into the resolved target of `$CD_ALIAS_DIR/<name>`.           |
| `cda-ls`       | List entries as `name -> resolved-target`.                         |
| `cda-mk [name]`| Symlink the current directory into `$CD_ALIAS_DIR` (default: `$PWD:t`). |
| `cda-rp <name>`| Print the resolved path of `$CD_ALIAS_DIR/<name>`.                     |

Default registry directory: `~/cd-alias`. Override by setting `CD_ALIAS_DIR` before
the module is loaded.

## Example

```zsh
cd ~/path/to/workspace/my-awesome-project
cda-mk myap              # creates ~/cd-alias/myap -> ~/path/to/workspace/my-awesome-project
cda-ls                   # myap -> /Users/you/path/to/workspace/my-awesome-project
cda myap                 # jumps to /Users/you/path/to/workspace/my-awesome-project
cda-rp myap              # prints /Users/you/path/to/workspace/my-awesome-project
```

## Install

Clone into Prezto's modules directory:

```zsh
git clone git@github.com:u9lyfish/cd-alias.git \ 
  "${ZPREZTODIR:-$HOME/.zprezto}/modules/cd-alias"
```

Then add `'cd-alias'` to the `pmodule` list in `~/.zpreztorc`:

```zsh
zstyle ':prezto:load' pmodule \
  'environment' \
  'terminal' \
  # ...existing modules...
  'cd-alias'
```

Reload your shell: `exec zsh`.

## Standalone (non-Prezto) use

`init.zsh` has no Prezto-specific calls, so any zsh setup can source it:

```zsh
git clone git@github.com:u9lyfish/cd-alias.git
source ./cd-alias/init.zsh
```

Or load via a plugin manager (Zinit, Antidote, etc.) that points at this repo.

## License

MIT — see [LICENSE](LICENSE).
