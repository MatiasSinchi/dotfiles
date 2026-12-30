#!/bin/sh
# Abre yazi en su propia sesión de Rex llamada "yazi" y la trae al frente.
# Si la sesión ya existe, solo cambia a ella. Lo usa Hyper+F (Hammerspoon).
# Es el gemelo de btop.sh; --cwd hace que siempre empiece en la carpeta personal.
REX=/opt/homebrew/bin/rex
JQ=/usr/bin/jq

ID=$("$REX" ls --json | "$JQ" -r '.sessions[] | select(.label == "yazi") | .session_id' | head -1)
if [ -z "$ID" ]; then
  ID=$("$REX" new yazi --cwd "$HOME" --json -- yazi | "$JQ" -r '.session_id')
fi

# Cliente de la app Rex (el Mac), para decirle que muestre esa sesión.
CLIENT=$("$REX" client ls --json | "$JQ" -r '[.clients[] | select(.info.kind == "app")][0].client_id')
"$REX" -C "$CLIENT" do session.select session_id="$ID"
open -a Rex
