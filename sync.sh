#!/usr/bin/env bash
# Sistema -> repo: copia tu configuración actual a ~/dotfiles/home y exporta el Brewfile.
# rsync usa --delete: lo que borres en el sistema también se borra del repo (solo dentro de
# las rutas de manifest.txt; los patrones de excludes.txt quedan protegidos).
set -euo pipefail
cd "$(dirname "$0")"
REPO="$PWD"
while IFS= read -r p; do
  [[ -z "$p" || "$p" == \#* ]] && continue
  if [[ -e "$HOME/$p" ]]; then
    # Sin -R: con -R, --delete también limpia los directorios padre implícitos (p. ej. .config/)
    # y cada entrada borraría lo que copiaron las demás. Así solo actúa dentro de la carpeta de $p.
    dest="$REPO/home/$(dirname "$p")"
    mkdir -p "$dest"
    rsync -a --delete --exclude-from="$REPO/excludes.txt" "$HOME/$p" "$dest/"
  else
    echo "aviso: no existe ~/$p (omitido)" >&2
  fi
done < manifest.txt
command -v brew >/dev/null && brew bundle dump --force --file=Brewfile >/dev/null && echo "Brewfile actualizado"
# Raycast: se exporta a mano desde la app (Settings > Advanced > Export). Copia el más reciente.
latest=$(ls -t "$HOME"/Documents/raycast_config/*.rayconfig 2>/dev/null | head -1 || true)
[[ -n "${latest:-}" ]] && cp "$latest" raycast/raycast.rayconfig && echo "Raycast: $(basename "$latest")"
echo "Listo. Revisa con: git -C ~/dotfiles status"
