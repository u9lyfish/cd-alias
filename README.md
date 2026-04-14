# Slinks

A tiny [Prezto](https://github.com/sorin-ionescu/prezto) module for managing a
flat directory of symlinks to your frequently visited paths — and jumping to
them by short name.

## Functions

| Function      | What it does                                                       |
| ------------- | ------------------------------------------------------------------ |
| `lsln`         | List entries as `name -> resolved-target`.                         |
| `cdln <name>`  | `cd` into the resolved target of `$SLINKS_DIR/<name>`.             |
| `mkln [name]`  | Symlink the current directory into `$SLINKS_DIR` (default: `$PWD:t`). |

Default registry directory: `~/slinks`. Override by setting `SLINKS_DIR` before
the module is loaded.

## Example

```zsh
cd ~/work/tmates
mkln tm                  # creates ~/slinks/tm -> ~/work/tmates
lsln                     # tm -> /Users/you/work/tmates
cdln tm                  # jumps to /Users/you/work/tmates
```

## Install

Clone into Prezto's modules directory:

```zsh
git clone git@code.byted.org:liuyuyang.benjamin/prezto-slinks.git \ 
  "${ZPREZTODIR:-$HOME/.zprezto}/modules/slinks"
```

Then add `'slinks'` to the `pmodule` list in `~/.zpreztorc`:

```zsh
zstyle ':prezto:load' pmodule \
  'environment' \
  'terminal' \
  # ...existing modules...
  'slinks'
```

Reload your shell: `exec zsh`.

## Standalone (non-Prezto) use

`init.zsh` has no Prezto-specific calls, so any zsh setup can source it:

```zsh
source /path/to/prezto-slinks/init.zsh
```

Or load via a plugin manager (Zinit, Antidote, etc.) that points at this repo.

## License

MIT — see [LICENSE](LICENSE).
