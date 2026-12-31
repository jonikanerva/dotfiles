#!/usr/bin/env bash

echo
echo "Updating terminal settings"
echo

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
  cd ~/.oh-my-zsh/custom/plugins
  git clone https://github.com/zsh-users/zsh-syntax-highlighting.git --quiet
fi

if [ -d ~/.oh-my-zsh ]; then
  echo "Update oh-my-zsh custom.."
  cd ~/.oh-my-zsh/custom
  curl --silent -O https://raw.githubusercontent.com/jonikanerva/dotfiles/main/joni.zsh
fi

if [ -d ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting ]; then
  echo "Update zsh syntax highlighting.."
  cd ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting
  git pull
fi

echo "Getting .rc files.."

cd ~
curl --silent -O https://raw.githubusercontent.com/jonikanerva/dotfiles/main/.zshrc
if [[ ! -e "$HOME/.zprofile" && ! -L "$HOME/.zprofile" ]]; then
  curl -fsSLo "$HOME/.zprofile" https://raw.githubusercontent.com/jonikanerva/dotfiles/main/.zprofile || exit 1
fi
curl --silent -O https://raw.githubusercontent.com/jonikanerva/dotfiles/main/.gitignore
curl --silent -O https://raw.githubusercontent.com/jonikanerva/dotfiles/main/.gitconfig
curl --silent -O https://raw.githubusercontent.com/jonikanerva/dotfiles/main/ruby/.gemrc

cd ~/.gnupg
curl --silent -O https://raw.githubusercontent.com/jonikanerva/dotfiles/main/gpg-agent.conf

cd ~/.config/mise
curl --silent -o config.toml https://raw.githubusercontent.com/jonikanerva/dotfiles/main/mise-config.toml

mkdir -p "$HOME/.config/uv" || exit 1
if [[ ! -e "$HOME/.config/uv/uv.toml" && ! -L "$HOME/.config/uv/uv.toml" ]]; then
  curl -fsSLo "$HOME/.config/uv/uv.toml" https://raw.githubusercontent.com/jonikanerva/dotfiles/main/uv.toml || exit 1
fi

if [ ! -d ~/Library/Application\ Support/com.mitchellh.ghostty ]; then
  mkdir -p ~/Library/Application\ Support/com.mitchellh.ghostty
fi

cd ~/Library/Application\ Support/com.mitchellh.ghostty
curl --silent -o config.ghostty https://raw.githubusercontent.com/jonikanerva/dotfiles/main/ghostty-config

echo "Done."
echo
