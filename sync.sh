#!/usr/bin/env bash
# Sistema -> repo: copia tu configuración actual a ~/dotfiles/home y exporta el Brewfile.
set -euo pipefail
cd "$(dirname "$0")"
REPO="$PWD"
while IFS= read -r p; do
  [[ -z "$p" || "$p" == \#* ]] && continue
  if [[ -e "$HOME/$p" ]]; then
    (cd "$HOME" && rsync -aR --exclude-from="$REPO/excludes.txt" "$p" "$REPO/home/")
  else
    echo "aviso: no existe ~/$p (omitido)" >&2
  fi
done < manifest.txt
command -v brew >/dev/null && brew bundle dump --force --file=Brewfile >/dev/null && echo "Brewfile actualizado"
# Raycast: se exporta a mano desde la app (Settings > Advanced > Export). Copia el más reciente.
latest=$(ls -t "$HOME"/Documents/raycast_config/*.rayconfig 2>/dev/null | head -1 || true)
[[ -n "${latest:-}" ]] && cp "$latest" raycast/raycast.rayconfig && echo "Raycast: $(basename "$latest")"
# Hoja de atajos: vive en iCloud (que ya la lleva a otra Mac), así que install.sh no la toca.
hoja="$HOME/Library/Mobile Documents/com~apple~CloudDocs/Personal/hoja-de-atajos.md"
if [[ -e "$hoja" ]]; then cp "$hoja" . && echo "Hoja de atajos actualizada"; else echo "aviso: no existe $hoja (omitido)" >&2; fi
echo "Listo. Revisa con: git -C ~/dotfiles status"
