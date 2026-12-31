#!/bin/bash
# El nvim único de Rex: una sesión "nvim" con un nvim escuchando en un socket.
#   nvim.sh            -> trae al frente la sesión (la crea con `nvim .` en ~ si no existe).
#   nvim.sh ARCHIVOS.. -> abre los archivos en ESE nvim (no lanza otro) y trae la sesión al frente.
# Lo usan Hyper+N (Hammerspoon), el alias `nv` (terminal), yazi y Nvim.app (vía nvim-rex).
# Rutas relativas se resuelven contra la carpeta desde donde se llama.
export PATH="/opt/homebrew/bin:/usr/bin:/bin"
unset REX_BLOCK REX_SESSION
REX=/opt/homebrew/bin/rex
JQ=/usr/bin/jq
NVIM=/opt/homebrew/bin/nvim
SOCK="$HOME/.cache/nvim-rex.sock"

args=()
for a in "$@"; do
  case "$a" in /*) args+=("$a") ;; *) args+=("$PWD/$a") ;; esac
done

# ¿Hay un nvim escuchando en el socket?
alive() { [ -S "$SOCK" ] && "$NVIM" --server "$SOCK" --remote-expr 1 >/dev/null 2>&1; }

open -a Rex

WINDOW=""
ID=$("$REX" ls --json | "$JQ" -r 'first(.sessions[] | select(.label == "nvim") | .session_id) // empty')
if [ -z "$ID" ]; then
  # Sin sesión: se crea con el nvim escuchando. El socket que quede es de un nvim muerto.
  rm -f "$SOCK"
  if [ ${#args[@]} -eq 0 ]; then
    CWD="$HOME"; args=(.)
  elif [ -d "${args[0]}" ]; then CWD="${args[0]}"
  else CWD=$(dirname "${args[0]}"); fi
  OUT=$("$REX" new nvim --cwd "$CWD" --json -- "$NVIM" --listen "$SOCK" "${args[@]}")
  ID=$(printf '%s' "$OUT" | "$JQ" -r '.session_id')
elif [ ${#args[@]} -gt 0 ]; then
  if alive; then
    "$NVIM" --server "$SOCK" --remote "${args[@]}"
  else
    # La sesión existe pero su nvim no escucha (la creó otra cosa): un nvim en una ventana nueva por archivo.
    for f in "${args[@]}"; do
      CWD=$([ -d "$f" ] && echo "$f" || dirname "$f")
      OUT=$("$REX" run -s "$ID" -c "$CWD" --interactive --json -- "$NVIM" "$f")
      WINDOW=$(printf '%s' "$OUT" | "$JQ" -r '.window_id')
    done
  fi
fi

# Cliente de la app Rex (el Mac); si la app estaba cerrada puede tardar en conectarse.
CLIENT=""
for i in $(seq 1 25); do
  CLIENT=$("$REX" client ls --json | "$JQ" -r 'first(.clients[] | select(.info.kind == "app" and .info.platform == "macos" and .principal.transport == "unix") | .client_id) // empty')
  [ -n "$CLIENT" ] && break
  sleep 0.2
done
[ -z "$CLIENT" ] && exit 0
if [ -n "$WINDOW" ]; then
  "$REX" -C "$CLIENT" do session.select session_id="$ID" window_id="$WINDOW"
else
  "$REX" -C "$CLIENT" do session.select session_id="$ID"
fi
