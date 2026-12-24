#!/usr/bin/env zsh
# Selector interactivo de presets de starship (fzf + vista previa en vivo)
# Uso: ~/.config/starship-picker.sh
# Flechas / escribir para filtrar | Enter = aplicar | Esc = cancelar

CONF="$HOME/.config/starship.toml"
BAK="$HOME/.config/starship.toml.bak"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

# Presets -> archivos temporales
mkdir -p "$TMP/presets"
for p in $(starship preset --list); do
  starship preset "$p" -o "$TMP/presets/$p.toml" 2>/dev/null
done
[[ -f "$BAK" ]] && cp "$BAK" "$TMP/presets/00-mi-config-anterior.toml"

# Repo de demostración para que se vean rama, cambios, etc.
DEMO="$TMP/demo/mi-proyecto/src"
mkdir -p "$DEMO"
(
  cd "$TMP/demo/mi-proyecto" || exit
  git init -q -b main
  echo '{"name":"demo","version":"1.0.0"}' > package.json
  echo 'print("hola")' > src/app.py
  git add . && git -c user.name=demo -c user.email=demo@example.com commit -qm init
  echo 'cambio' >> src/app.py      # archivo modificado
  echo 'nuevo'  > src/nuevo.txt    # archivo sin seguimiento
)

export TMP DEMO
choice=$(ls "$TMP/presets" | sed 's/\.toml$//' | fzf \
  --layout=reverse --height=100% --border \
  --prompt="preset > " \
  --header="↑↓ navegar · escribir filtra · Enter aplica · Esc cancela" \
  --preview-window="down:60%:wrap" \
  --preview='
    f="$TMP/presets/{}.toml"
    w="${FZF_PREVIEW_COLUMNS:-80}"
    echo "── {} ──"; echo
    echo "[ comando OK ]"
    (cd "$DEMO" && STARSHIP_SHELL=bare STARSHIP_CONFIG="$f" starship prompt --path "$DEMO" --terminal-width "$w")
    echo; echo
    echo "[ comando con error ]"
    (cd "$DEMO" && STARSHIP_SHELL=bare STARSHIP_CONFIG="$f" starship prompt --path "$DEMO" --terminal-width "$w" --status 1 --cmd-duration 3500)
    echo')

[[ -z "$choice" ]] && { echo "Cancelado, no se cambió nada."; exit 0; }

cp "$TMP/presets/$choice.toml" "$CONF"
echo "Aplicado: $choice  →  $CONF"
echo "Presiona Enter en tu prompt para verlo."
