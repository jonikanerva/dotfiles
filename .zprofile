eval "$(/opt/homebrew/bin/brew shellenv)"

typeset -U path PATH
path=("$HOME/.local/bin" $path)

# Make mise tools available in non-interactive login shells
path=("$HOME/.local/share/mise/shims" $path)
