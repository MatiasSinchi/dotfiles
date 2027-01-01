#!/usr/bin/env bash
# Repo -> sistema: restaura la configuración en $HOME. Lo existente se guarda antes en ~/dotfiles-backup-<fecha>.
set -euo pipefail
cd "$(dirname "$0")"
bk="$HOME/dotfiles-backup-$(date +%Y%m%d-%H%M%S)"
# --no-perms: git no guarda permisos de carpetas; sin esto, $HOME y ~/Library pasarían de 700 a 755.
rsync -a --no-perms --backup --backup-dir="$bk" --exclude-from=excludes.txt home/ "$HOME/"
echo "Restaurado. Copia de lo reemplazado (si había): $bk"
echo "Siguientes pasos: brew bundle --file=Brewfile ; importar tu export .rayconfig en Raycast (guardado aparte; pide la contraseña del export);"
echo "recargar Hammerspoon y reiniciar Karabiner-Elements; gh auth login."
