#!/bin/sh
# Abre btop en su propia sesión de Rex llamada "btop" y la trae al frente.
# Si la sesión ya existe, solo cambia a ella. Lo usan Hyper+B (Hammerspoon)
# y cmd+shift+b (acción btop_window en init.lua).
REX=/opt/homebrew/bin/rex
JQ=/usr/bin/jq

ID=$("$REX" ls --json | "$JQ" -r '.sessions[] | select(.label == "btop") | .session_id' | head -1)
if [ -z "$ID" ]; then
  ID=$("$REX" new btop --json -- btop | "$JQ" -r '.session_id')
fi

# Cliente de la app Rex (el Mac), para decirle que muestre esa sesión.
CLIENT=$("$REX" client ls --json | "$JQ" -r '[.clients[] | select(.info.kind == "app")][0].client_id')
"$REX" -C "$CLIENT" do session.select session_id="$ID"
open -a Rex
