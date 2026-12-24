#!/usr/bin/env bash
# Repo -> sistema: restaura la configuración en $HOME. Lo existente se guarda antes en ~/dotfiles-backup-<fecha>.
set -euo pipefail
cd "$(dirname "$0")"
bk="$HOME/dotfiles-backup-$(date +%Y%m%d-%H%M%S)"
rsync -a --backup --backup-dir="$bk" --exclude-from=excludes.txt home/ "$HOME/"
echo "Restaurado. Copia de lo reemplazado (si había): $bk"
echo "Siguientes pasos: brew bundle --file=Brewfile ; importar raycast/raycast.rayconfig en Raycast (pide la contraseña del export);"
echo "recargar Hammerspoon y reiniciar Karabiner-Elements; gh auth login."
