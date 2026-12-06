#!/bin/bash

echo 'started symlinking script'
echo 'note that this script has to be inside dotfiles/ when executed'

echo 'making sure dir ~/.config exists'
mkdir -p ~/.config
echo 'making sure dir ~/.emacs.d exists'
mkdir -p ~/.emacs.d

echo 'symlinking neovim'
ln -sf "$(pwd)/nvim" ~/.config/nvim
echo 'DONE'
echo 'symlinking wezterm'
ln -sf "$(pwd)/.config/wezterm" ~/.config/wezterm
echo 'DONE'
echo 'symlinking emacs (2 steps)'
echo 'EMACS 1/2: symlinking init.el'
ln -sf "$(pwd)/emacs/init.el" ~/.emacs.d/init.el
echo 'EMACS 2/2: symlinking pavka-loves-emacs.org'
ln -sf "$(pwd)/emacs/pavka-loves-emacs.org" ~/.emacs.d/pavka-loves-emacs.org
echo 'DONE'
echo 'symlinking nushell'
ln -sf "$(pwd)/nushell" ~/.config/nushell
echo 'DONE'
