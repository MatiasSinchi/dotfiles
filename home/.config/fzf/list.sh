#!/bin/sh
# Lista archivos para Ctrl+F con rutas absolutas. Uso: list.sh here|home
#   here: carpeta desde donde se abrió fzf
#   home: cambia a ~ sin cerrar fzf (Alt+H)
if [ "$1" = home ]; then cd "$HOME" || exit 1; fi
dir=$(pwd)
"$HOME/.config/fzf/files.sh" f | sed "s|^|$dir/|"
