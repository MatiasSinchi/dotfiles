#!/bin/sh
# Lista archivos (f) o carpetas (d) para fzf. Uso: files.sh [f|d]
# Lo usan FZF_DEFAULT_COMMAND, Ctrl+F (archivos) y Ctrl+D (carpetas) de ~/.zshrc.
#
# - Siempre se excluyen carpetas pesadas o sin interés (en cualquier nivel).
# - Solo cuando estás en ~ se excluyen además carpetas de caché/apps del home
#   (con "/" delante = solo en la raíz de la búsqueda) y se agrega iCloud Drive,
#   que está en ~/iCloud (symlink) y fd no entraría solo.
type="${1:-f}"

base() {
  fd --type "$type" --hidden \
    --exclude .git --exclude node_modules --exclude Library --exclude .Trash \
    --exclude .cache --exclude .npm --exclude .nvm --exclude .pnpm-store \
    --exclude .gradle --exclude .pub-cache --exclude .docker --exclude .oh-my-zsh \
    --exclude flutter --exclude .DS_Store "$@"
}

if [ "$PWD" = "$HOME" ]; then
  base \
    --exclude /.local --exclude /.tldrc --exclude /.vscode --exclude /.codex \
    --exclude /.dotnet --exclude /.p2 --exclude /.m2 --exclude /.claude \
    --exclude /.venvs --exclude /.sqldeveloper --exclude /.oraclesqldeveloperdatamodeler \
    --exclude /Movies --exclude /Applications
  [ -d "$HOME/iCloud" ] && base . iCloud
else
  base
fi
