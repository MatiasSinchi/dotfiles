#!/usr/bin/env bash
# Lista archivos (f) o carpetas (d) para fzf. Uso: files.sh [f|d]
# Lo usan FZF_DEFAULT_COMMAND, Ctrl+F (archivos) y Ctrl+D (carpetas) de ~/.zshrc.
#
# - Las exclusiones salen de ~/.config/fzf/excludes.txt (la misma lista que usa nvim):
#   [always] en cualquier nivel; [home] solo cuando estás en ~ ("/" delante = solo en la
#   raíz de la búsqueda). Cambia la lista ahí, no aquí.
# - Solo cuando estás en ~ se agrega además iCloud Drive, que está en ~/iCloud
#   (symlink) y fd no entraría solo.
type="${1:-f}"
EXCL="$HOME/.config/fzf/excludes.txt"

# Imprime las exclusiones de una sección de excludes.txt, una por línea.
section() {
  awk -v s="$1" '
    /^[[:space:]]*(#|$)/ { next }
    /^\[.*\]$/ { cur = substr($0, 2, length($0) - 2); next }
    cur == s { print }
  ' "$EXCL"
}

# Convierte las exclusiones de una sección en el array global `args` (--exclude X ...).
load() {
  local e
  while IFS= read -r e; do args+=(--exclude "$e"); done < <(section "$1")
}

args=()
load always
[ "$PWD" = "$HOME" ] && load home

fd --type "$type" --hidden "${args[@]}"
if [ "$PWD" = "$HOME" ] && [ -d "$HOME/iCloud" ]; then
  fd --type "$type" --hidden "${args[@]}" . iCloud
fi
