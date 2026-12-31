eval "$(/opt/homebrew/bin/brew shellenv)"

typeset -U path PATH
path=("$HOME/.local/bin" $path)
