#
# Manage ~/cd-alias — a flat directory of symlinks to frequently visited paths.
#
# Authors:
#   liuyuyang
#

# Return if requirements are not met.
if [[ $TERM == 'dumb' ]]; then
  return 1
fi

# Where the symlink registry lives. Override before loading the module.
: ${CD_ALIAS_DIR:=$HOME/cd-alias}

# Autoload functions.
fpath=("${0:h}/functions" $fpath)

autoload -Uz cda cda-ls cda-mk cda-rp
