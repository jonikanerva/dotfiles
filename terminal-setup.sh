#!/usr/bin/env bash

echo
echo "Updating terminal settings"
echo

base_url="https://raw.githubusercontent.com/jonikanerva/dotfiles/main"

# Check we have Git
command -v git > /dev/null

if [[ $? != 0 ]]; then
  echo "Install git first!"
  exit
fi

# Check we have Curl
command -v curl > /dev/null

if [[ $? != 0 ]]; then
  echo "Install curl first!"
  exit
fi

# Check .gnupg dir
if [ ! -d ~/.gnupg ]; then
  mkdir ~/.gnupg
fi

if [ ! -d ~/.config/mise ]; then
  mkdir -p ~/.config/mise
fi

# Fetch oh-my-zsh
if [ ! -d ~/.oh-my-zsh ]; then
  echo "Getting oh-my-zsh.."
  git clone https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh --quiet

  mkdir -p ~/.oh-my-zsh/custom/plugins
  git clone --quiet https://github.com/zsh-users/zsh-syntax-highlighting.git "$HOME/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting"
fi

if [ -d ~/.oh-my-zsh ]; then
  echo "Update oh-my-zsh custom.."
  curl -fsSLo "$HOME/.oh-my-zsh/custom/joni.zsh" "$base_url/joni.zsh"
fi

if [ -d ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting ]; then
  echo "Update zsh syntax highlighting.."
  git -C "$HOME/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting" pull
fi

echo "Getting .rc files.."

mkdir -p "$HOME/.config/uv" "$HOME/Library/Application Support/com.mitchellh.ghostty" || exit 1

curl -fsSLo "$HOME/.zshrc" "$base_url/.zshrc"
curl -fsSLo "$HOME/.zprofile" "$base_url/.zprofile"
curl -fsSLo "$HOME/.gitignore" "$base_url/.gitignore"
curl -fsSLo "$HOME/.gitconfig" "$base_url/.gitconfig"
curl -fsSLo "$HOME/.gemrc" "$base_url/ruby/.gemrc"
curl -fsSLo "$HOME/.gnupg/gpg-agent.conf" "$base_url/gpg-agent.conf"
curl -fsSLo "$HOME/.config/mise/config.toml" "$base_url/mise-config.toml"
curl -fsSLo "$HOME/.config/uv/uv.toml" "$base_url/uv.toml"
curl -fsSLo "$HOME/Library/Application Support/com.mitchellh.ghostty/config.ghostty" "$base_url/ghostty-config"

echo "Done."
echo
