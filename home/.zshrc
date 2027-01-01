# ============================================================================
#  ~/.zshrc  —  ordenado por secciones
#  1. Oh My Zsh y plugins     5. Alias: básicos y navegación
#  2. Entorno y PATH          6. Alias: git
#  3. Desarrollo              7. Alias: TUI (yazi, fzf, lazygit, ...)
#  4. fzf (config)            8. Alias: IA y herramientas extra
#                             9. Funciones
#                            10. Inicialización final (orden importa)
# ============================================================================


# ----------------------------------------------------------------------------
# 1. OH MY ZSH Y PLUGINS
# ----------------------------------------------------------------------------
export ZSH="$HOME/.oh-my-zsh"

# Vacío: el prompt lo maneja Starship (se inicializa al final)
ZSH_THEME=""

plugins=(git zsh-syntax-highlighting)
# vi-mode solo fuera de nvim: su terminal ya tiene modo normal (Esc Esc),
# y las dos capas se pisan. nvim define $NVIM en las terminales que abre.
[[ -z $NVIM ]] && plugins+=(zsh-vi-mode)

# zsh-vi-mode: inicializar al cargar, no en el primer prompt.
# Si no, pisa los atajos de fzf (Ctrl+T, Alt+C) y atuin (Ctrl+R) cargados después.
ZVM_INIT_MODE=sourcing
# No interferir con el cursor de Ghostty
ZVM_CURSOR_STYLE_ENABLED=false

# Catppuccin Macchiato para zsh-syntax-highlighting (debe ir antes de cargar el plugin)
source "$HOME/.config/zsh/catppuccin_macchiato-zsh-syntax-highlighting.zsh"
source "$ZSH/oh-my-zsh.sh"
# Sin el plugin, zsh elegiría atajos vi igualmente porque EDITOR=nvim
[[ -n $NVIM ]] && bindkey -e

# zsh-autosuggestions (instalado vía Homebrew)
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# El "super Tab" se define en la sección 10, después de fzf.


# ----------------------------------------------------------------------------
# 2. ENTORNO Y PATH
# ----------------------------------------------------------------------------
export EDITOR="nvim"
export VISUAL="nvim"

export PATH="$PATH:$HOME/flutter/bin"

export PNPM_HOME="$HOME/Library/pnpm"
export PATH="$PNPM_HOME/bin:$PATH"

export PATH="$HOME/.cargo/bin:$PATH"


# ----------------------------------------------------------------------------
# 3. DESARROLLO (node, angular, pnpm)
# ----------------------------------------------------------------------------
export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"

# Autocompletado de Angular CLI
source <(ng completion script)

alias serve="ng serve -o"
alias pn="pnpm"
alias gr="go run ."   # reemplaza el gr (git remote) del plugin git


# ----------------------------------------------------------------------------
# 4. FZF — configuración (evita que se cuelgue indexando)
#    Por defecto fzf usa `find` y recorre TODO desde el directorio actual:
#    Library, node_modules, el disco externo del backup de iPhone, etc.
#    Con `fd` + exclusiones solo mira lo útil, y fd no sigue symlinks.
# ----------------------------------------------------------------------------
# La lista de archivos y las exclusiones viven en ~/.config/fzf/files.sh
# (editar ese archivo para excluir o incluir carpetas; no hace falta recargar el shell).
export FZF_DEFAULT_COMMAND="$HOME/.config/fzf/files.sh f"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="$HOME/.config/fzf/files.sh d"

export FZF_DEFAULT_OPTS="--height=40% --layout=reverse --border --info=inline --bind=ctrl-/:toggle-preview"
# Colores Catppuccin Macchiato para fzf
export FZF_DEFAULT_OPTS="$FZF_DEFAULT_OPTS \
--color=bg+:#363a4f,bg:#16192a,spinner:#f4dbd6,hl:#ed8796 \
--color=fg:#cad3f5,header:#ed8796,info:#c6a0f6,pointer:#f4dbd6 \
--color=marker:#b7bdf8,fg+:#cad3f5,prompt:#c6a0f6,hl+:#ed8796 \
--color=selected-bg:#494d64,border:#6e738d,label:#cad3f5"
# Tema de bat (previews de fzf/yazi y delta)
export BAT_THEME="Catppuccin Macchiato"

# Ctrl+F (buscador de archivos): teclas dentro de fzf
#   Enter       abre el archivo (abrir)
#   Ctrl+P      copia la ruta absoluta al portapapeles
#   Ctrl+O      lo abre en yazi
#   Ctrl+Space  pega el nombre en la terminal
#   Ctrl+R      cambia la búsqueda a ~ (home) sin cerrar fzf
#   Ctrl+T      vuelve a buscar desde la carpeta donde abriste fzf
export FZF_CTRL_T_OPTS="--preview '$HOME/.config/fzf/preview.sh {}' \
  --bind 'enter:execute($HOME/.local/bin/abrir {})+abort' \
  --bind 'ctrl-p:execute-silent($HOME/.config/fzf/copiar.sh {})+abort' \
  --bind 'ctrl-o:execute(yazi {})+abort' \
  --bind 'ctrl-space:accept' \
  --bind 'ctrl-r:reload($HOME/.config/fzf/list.sh home)+change-prompt(home > )' \
  --bind 'ctrl-t:reload($HOME/.config/fzf/list.sh here)+change-prompt(> )' \
  --header '^p path · ^o yazi · ^r home · ^t aquí · ^spc pegar'"
export FZF_ALT_C_OPTS="--preview '$HOME/.config/fzf/preview.sh {}'"


# ----------------------------------------------------------------------------
# 5. ALIAS: BÁSICOS Y NAVEGACIÓN
# ----------------------------------------------------------------------------
alias h="cd ~"
alias e="exit"
alias repos="cd ~/Documents/git_repos"
alias jrdev="cd ~/Documents/git_repos/jrDev"
alias uni="cd ~/Universidad/6to"
alias icloud="cd ~/iCloud"   # symlink a iCloud Drive (no lo indexa fzf desde ~)
alias .config="$HOME/.config"      # entrar a la carpeta config (raycast, karabiner, etc.)

alias rm='trash'                   # rm manda a la papelera (no acepta -r ni -f: usa `rm carpeta`)
alias tl="tldr"
alias as-tree="tree --fromfile"    # as-tree (deprecado) reemplazado por tree --fromfile

# lsd en lugar de ls
alias ls="lsd"
alias ll="lsd -l"
alias la="lsd -la"
alias lt="lsd --tree"

# Editores
alias n="nvim ."
# nv ARCHIVOS: los abre en el nvim único de Rex (sesión "nvim"); sin argumentos solo lo trae al frente
alias nv="$HOME/.config/rex/nvim.sh"
alias vsc="code ."

# Configuración
alias cfg="nvim ~/.zshrc"
alias scfg="source ~/.zshrc"
alias vcfg="nvim ~/.vimrc"
alias nvcfg="nvim ~/.config/nvim/"


# ----------------------------------------------------------------------------
# 6. ALIAS: GIT
# ----------------------------------------------------------------------------
alias gs="git status -s"
alias ga="git add ."
alias gc="git commit -m"
alias gca="git commit -am"
alias gp="git push"
alias gpull="git pull"
alias gf="git fetch"
alias gch="git checkout"
alias gcl="git clone"
alias gbr="git branch -vv"
alias gmr="git merge"
alias grb="git rebase"
alias gl="git log --oneline --graph --decorate"
alias gtree="git log --graph --abbrev-commit --decorate --format=format:'%C(bold blue)%h%C(reset) - %C(bold green)(%ar)%C(reset) %C(white)%s%C(reset) %C(dim white)- %an%C(reset)%C(bold yellow)%d%C(reset)' --all"


# ----------------------------------------------------------------------------
# 7. ALIAS: TUI
# ----------------------------------------------------------------------------
alias lazy="lazygit"        # git en TUI
alias f="fzf"            # buscador difuso (usa FZF_DEFAULT_COMMAND de arriba)
alias yt="youtube-tui"   # YouTube en TUI (cargo)
# y  -> yazi, es una función (ver sección 9) para que el shell quede en la carpeta donde sales


# ----------------------------------------------------------------------------
# 8. ALIAS: IA Y HERRAMIENTAS EXTRA
# ----------------------------------------------------------------------------
alias c="claude"
alias cop="copilot"
alias a="agy"

# Estos solo se activan si la herramienta está instalada:
#   brew install bat zoxide btop git-delta lazydocker
command -v btop       >/dev/null 2>&1 && alias top="btop"
command -v lazydocker >/dev/null 2>&1 && alias ld="lazydocker"
command -v bat        >/dev/null 2>&1 && alias b="bat"


# ----------------------------------------------------------------------------
# 9. FUNCIONES
# ----------------------------------------------------------------------------

# y: abre yazi y, al salir con q, deja el shell en la carpeta donde terminaste.
# Q = salir y dejar el shell en la carpeta actual de yazi. q = salir sin cambiar de carpeta.
function y() {
  local tmp cwd
  tmp="$(mktemp -t yazi-cwd.XXXXXX)"
  command yazi "$@" --cwd-file="$tmp"
  IFS= read -r -d '' cwd < "$tmp"
  [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
  command rm -f -- "$tmp"   # `command` evita el alias rm=trash
}

# audio: selector de salida de audio (switchaudio-osx + fzf) con modo normal estilo vim.
#   Abre en modo normal (prompt `normal>`): j/k mover · g/G primero/último · Enter elegir · q salir
#   i o / = pasar a insert (escribes para filtrar) · Esc = volver a normal (no cierra).
#   Esc+tecla muy rápido llega como Alt+tecla: alt-j/k/g/q hacen Esc + esa tecla.
function audio() {
  local dev keys="j,k,g,G,i,/,q" norm="change-prompt(normal> )+rebind(j,k,g,G,i,/,q)"
  dev=$(SwitchAudioSource -a -t output | fzf --prompt="normal> " --height=40% --cycle \
    --bind "esc:transform:[[ \$FZF_PROMPT == 'normal> ' ]] || echo '$norm'" \
    --bind "j:down,k:up,g:first,G:last,q:abort" \
    --bind "alt-j:$norm+down,alt-k:$norm+up,alt-g:$norm+first,alt-q:abort" \
    --bind "i:unbind($keys)+change-prompt(salida> )" \
    --bind "/:unbind($keys)+change-prompt(salida> )") \
    && SwitchAudioSource -s "$dev" -t output
}

# ----------------------------------------------------------------------------
# 10. INICIALIZACIÓN FINAL (el orden importa)
#     fzf primero, atuin después => Ctrl+R es el historial de atuin;
#     fzf: Ctrl+F busca archivos (antes Ctrl+T). Ctrl+D carpetas (antes Alt+C).
#     starship siempre al final.
# ----------------------------------------------------------------------------
fzf_default_completion=expand-or-complete   # evita un bucle con el widget de abajo
source <(fzf --zsh)

# Super Tab: acepta la sugerencia gris si está visible; si no, autocompleta.
# Tras un espacio o una / (`cd <Tab>`, `cd dir/<Tab>`) lista las opciones, aunque haya sugerencia.
# `**<Tab>` sigue abriendo fzf. Debe ir después de fzf, que también asigna Tab.
accept-suggestion-or-complete() {
  if [[ -n $POSTDISPLAY && $LBUFFER != *'**' && $LBUFFER != *[' /'] ]]; then
    zle autosuggest-accept
  else
    zle fzf-completion
  fi
}
zle -N accept-suggestion-or-complete
# Sin esto, zsh-autosuggestions borra la sugerencia antes de ejecutar el widget
ZSH_AUTOSUGGEST_IGNORE_WIDGETS+=(accept-suggestion-or-complete)
bindkey -M viins '^I' accept-suggestion-or-complete
bindkey -M emacs '^I' accept-suggestion-or-complete

# Ctrl+F = buscar archivos con fzf (Ctrl+T vuelve a su función original).
# Ctrl+D = buscar directorios con fzf (Alt+C vuelve a su función original).
# IGNORE_EOF es obligatorio para que zsh no intercepte Ctrl+D como EOF en línea vacía
# (y no cambia stty eof, así que Ctrl+D sigue mandando EOF en python, node, cat, ssh).
# Ojo: Karabiner usa Ctrl+A para escribir "->", no Ctrl+F ni Ctrl+D.
setopt IGNORE_EOF
for _m in emacs viins vicmd; do
  bindkey -M $_m '^F' fzf-file-widget
  bindkey -M $_m '^T' transpose-chars
  bindkey -M $_m '^D' fzf-cd-widget
done
bindkey -M emacs '\ec' capitalize-word
bindkey -M viins -r '\ec'
bindkey -M vicmd -r '\ec'
unset _m

. "$HOME/.atuin/bin/env"
eval "$(atuin init zsh)"

command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh)"   # cd inteligente: z <parte-del-nombre>

# Opcional: fastfetch al abrir la primera terminal
#if command -v fastfetch &> /dev/null && [ ${SHLVL} -eq 1 ]; then fastfetch; fi

eval "$(starship init zsh)"
