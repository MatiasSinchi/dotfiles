#!/bin/sh
# Copia la ruta absoluta del archivo seleccionado (Ctrl+P dentro de Ctrl+F)
case "$1" in
  /*) p=$1 ;;
  *) p="$(pwd)/$1" ;;
esac
printf %s "$p" | pbcopy
