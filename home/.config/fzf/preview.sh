#!/bin/sh
# Vista previa de fzf: carpeta -> árbol; binario -> aviso; texto -> bat (o head).
f="$1"
if [ -d "$f" ]; then
  tree -C -L 2 -- "$f" | head -50
  exit 0
fi
if [ "$(file --mime-encoding -b -- "$f")" = "binary" ]; then
  echo "(archivo binario: sin vista previa)"
  exit 0
fi
if command -v bat >/dev/null 2>&1; then
  bat --style=numbers --color=always --line-range :200 -- "$f"
else
  head -200 -- "$f"
fi
