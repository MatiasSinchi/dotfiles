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

plugins=(git zsh-syntax-highlighting zsh-vi-mode)

# zsh-vi-mode: inicializar al cargar, no en el primer prompt.
# Si no, pisa los atajos de fzf (Ctrl+T, Alt+C) y atuin (Ctrl+R) cargados después.
ZVM_INIT_MODE=sourcing
# No interferir con el cursor de Ghostty
ZVM_CURSOR_STYLE_ENABLED=false

source "$ZSH/oh-my-zsh.sh"

# zsh-autosuggestions (instalado vía Homebrew)
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh


# ----------------------------------------------------------------------------
# 2. ENTORNO Y PATH
# ----------------------------------------------------------------------------
export EDITOR="nvim"
export VISUAL="nvim"

export PATH="$PATH:$HOME/flutter/bin"

export PNPM_HOME="$HOME/Library/pnpm"
export PATH="$PNPM_HOME/bin:$PATH"


# ----------------------------------------------------------------------------
# 3. DESARROLLO (node, angular, pnpm)
# ----------------------------------------------------------------------------
export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"

# Autocompletado de Angular CLI
source <(ng completion script)

alias serve="ng serve -o"
alias pn="pnpm"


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

# Ctrl+F (buscador de archivos): teclas dentro de fzf
#   Enter       abre el archivo en nvim
#   Ctrl+P      copia la ruta completa al portapapeles
#   Ctrl+O      lo abre en yazi (carpeta con el archivo seleccionado)
#   Ctrl+Space  pega el nombre en la terminal (el comportamiento clásico)
export FZF_CTRL_T_OPTS="--preview '$HOME/.config/fzf/preview.sh {}' \
  --bind 'enter:execute(nvim {})+abort' \
  --bind 'ctrl-p:execute-silent(printf %s \"\$PWD\"/{} | pbcopy)+abort' \
  --bind 'ctrl-o:execute(yazi {})+abort' \
  --bind 'ctrl-space:accept' \
  --header 'enter: nvim | ^p: copiar ruta | ^o: yazi | ^space: pegar nombre'"
export FZF_ALT_C_OPTS="--preview '$HOME/.config/fzf/preview.sh {}'"


# ----------------------------------------------------------------------------
# 5. ALIAS: BÁSICOS Y NAVEGACIÓN
# ----------------------------------------------------------------------------
alias h="cd ~"
alias repos="cd ~/Documents/git_repos"
alias jrdev="cd ~/Documents/git_repos/jrDev"
alias uni="cd ~/Universidad/6to"
alias icloud="cd ~/iCloud"   # symlink a iCloud Drive (no lo indexa fzf desde ~)
alias .config="$HOME/.config"      # entrar a la carpeta config (raycast, karabiner, etc.)

alias rm='trash'                   # rm manda a la papelera (no acepta -r ni -f: usa `rm carpeta`)
alias as-tree="tree --fromfile"    # as-tree (deprecado) reemplazado por tree --fromfile

# lsd en lugar de ls
alias ls="lsd"
alias ll="lsd -l"
alias la="lsd -la"
alias lt="lsd --tree"

# Editores
alias n="nvim ."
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
alias l="lazygit"        # git en TUI
alias f="fzf"            # buscador difuso (usa FZF_DEFAULT_COMMAND de arriba)
# y  -> yazi, es una función (ver sección 9) para que el shell quede en la carpeta donde sales


# ----------------------------------------------------------------------------
# 8. ALIAS: IA Y HERRAMIENTAS EXTRA
# ----------------------------------------------------------------------------
alias c="claude"
alias cop="copilot"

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

# ----------------------------------------------------------------------------
# 10. INICIALIZACIÓN FINAL (el orden importa)
#     fzf primero, atuin después => Ctrl+R es el historial de atuin;
#     fzf: Ctrl+F busca archivos (antes Ctrl+T). Ctrl+D carpetas (antes Alt+C).
#     starship siempre al final.
# ----------------------------------------------------------------------------
source <(fzf --zsh)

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

# YouTube TUI (cargo) y alias
export PATH="$HOME/.cargo/bin:$PATH"
alias yt='youtube-tui'
