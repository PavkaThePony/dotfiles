$emacsDir = "$env:APPDATA\.emacs.d"
New-Item -ItemType Directory -Force -Path $emacsDir

New-Item -ItemType SymbolicLink -Path "$emacsDir\init.el" -Target "$HOME\dotfiles\emacs\init.el" -Force
New-Item -ItemType SymbolicLink -Path "$emacsDir\pavka-loves-emacs.org" -Target "$HOME\dotfiles\emacs\pavka-loves-emacs.org" -Force
