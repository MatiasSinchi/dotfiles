#!/bin/bash
# Manda a la Papelera los archivos de bloqueo de Office (~$*.docx, .xlsx, .pptx…)
# de la carpeta actual (no entra en subcarpetas). Lo llama la tecla T de yazi.
# No hace nada si Word, Excel o PowerPoint están abiertos.

avisar() {
  /usr/bin/osascript -e 'on run argv' \
    -e 'display notification (item 1 of argv) with title "Yazi: limpiar Office"' \
    -e 'end run' "$1" >/dev/null 2>&1
  echo "$1"
}

if /usr/bin/pgrep -f '/Contents/MacOS/Microsoft (Word|Excel|PowerPoint)' >/dev/null; then
  avisar "Office está abierto: ciérralo y vuelve a intentarlo."
  exit 1
fi

shopt -s nullglob nocaseglob
archivos=()
for f in "$PWD"/'~$'*.{doc,docx,docm,dot,dotx,dotm,xls,xlsx,xlsm,xlsb,ppt,pptx,pptm}; do
  # Los de bloqueo son archivos normales y diminutos (~165 bytes); lo demás no se toca.
  [[ -f "$f" && ! -L "$f" ]] || continue
  (( $(/usr/bin/stat -f %z "$f") <= 1024 )) && archivos+=("$f")
done

if (( ${#archivos[@]} == 0 )); then
  avisar "No hay temporales de Office en esta carpeta."
elif /usr/bin/trash "${archivos[@]}"; then
  avisar "${#archivos[@]} temporal(es) a la Papelera."
else
  avisar "No se pudieron mover todos los temporales."
  exit 1
fi
