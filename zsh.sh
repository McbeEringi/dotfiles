#!/usr/bin/bash
export LANG=C
yay -S --noconfirm zsh zsh-autosuggestions zsh-completions zsh-syntax-highlighting
chsh -s /usr/bin/zsh
