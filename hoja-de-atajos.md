**Hoja de atajos** · `za` abre o cierra una app · `zR` / `zM` todas · `/## app` busca una · `gf` sobre una ruta la abre

## Karabiner

| Conf      | Archivo                              |
| --------- | ------------------------------------ |
| Principal | `~/.config/karabiner/karabiner.json` |

**Remapeos**

| Tecla               | Acción                                              |
| ------------------- | --------------------------------------------------- |
| `Caps`              | `Esc`, al pulsar (para `Ctrl`, la tecla Ctrl)       |
| `⌥N` / `⌥⇧N`        | `ñ` / `Ñ`                                           |
| `⌥-`                | `->`                                                |
| `⌥H/J/K/L`          | Flechas ← ↓ ↑ → (en nvim pasan tal cual)            |
| `Right Cmd` + tecla | Hyper (`✦`): atajos de Raycast y Hammerspoon        |

**Si falla**

| Síntoma                           | Arreglo                                             |
| --------------------------------- | --------------------------------------------------- |
| `⌥HJKL` no son flechas en zsh     | `karabiner_cli --set-variables '{"in_nvim":0}'`     |
| `⌥HJKL` son flechas en nvim       | Cambia de panel y vuelve (nvim avisa al tomar foco) |

## Raycast

| Conf                 | Archivo                         |
| -------------------- | ------------------------------- |
| Atajos               | En la app: Ajustes → Extensions |
| Export para dotfiles | `~/Documents/raycast_config/`   |
| Scripts              | `~/Documents/raycast_scripts/`  |

**Abrir** (`✦` = Right Cmd; en Raycast se ve `⇧✦`)

| Tecla | App      | Tecla | App       | Tecla | App                 |
| ----- | -------- | ----- | --------- | ----- | ------------------- |
| `✦T`  | Rex      | `✦M`  | Mail      | `✦H`  | Portapapeles        |
| `✦C`  | ChatGPT  | `✦N`  | Notes     | `✦ -` | Spotify             |
| `✦O`  | Claude   | `✦R`  | Reminders | `✦ ,` | Ajustes del sistema |
| `✦D`  | DeepSeek | `✦P`  | Preview   | `✦ /` | WhatsApp            |
| `✦I`  | Gemini   | `✦E`  | Excel     | `✦ .` | Writing Tools       |
| `✦S`  | Safari   | `✦W`  | Word      | `✦ ;` | Snippets            |
| `✦G`  | Chrome   | `✦V`  | VS Code   | `✦ '` | Quicklinks          |
| `✦F`  | Finder   | `✦U`  | GitHub    | `✦␣`  | Dictado             |

**Ventanas y sistema**

| Tecla                 | Acción                                 |
| --------------------- | -------------------------------------- |
| `⌥⌘H` / `⌥⌘L`         | Mitad izquierda / derecha              |
| `⌥⌘G` / `⌥⌘F` / `⌥⌘M` | Maximizar / pantalla completa / centro |
| `⌥←` / `⌥→`           | Esquina superior izquierda / derecha   |
| `⌥↓` / `⌥↑`           | Esquina inferior izquierda / derecha   |
| `✦ \`                 | Mover a la otra pantalla               |
| `⌥Space`              | Buscar archivos                        |
| `⇧⌘A` / `⇧⌘Q`         | Cambiar de ventana / cerrar apps       |
| `⌥D`                  | Downloads                              |

**Spotify**

| Tecla                 | Acción                       |
| --------------------- | ---------------------------- |
| `⇧⌘-` / `⇧⌘0` / `⇧⌘=` | Pausa / anterior / siguiente |
| `⇧⌘9`                 | Repetir                      |
| `⌥⌘-` / `⌥⌘=`         | Volumen menos / más          |

## Hammerspoon

| Conf      | Archivo                   |
| --------- | ------------------------- |
| Principal | `~/.hammerspoon/init.lua` |

| Tecla                   | Acción                                                            |
| ----------------------- | ----------------------------------------------------------------- |
| `✦A`                    | btop en su sesión de Rex                                          |
| `✦F`                    | yazi en su sesión de Rex                                          |
| `✦V`                    | nvim único en su sesión de Rex (`nvim .` en ~); si ya existe, lo trae |
| `✦Y`                    | Trae al frente la ventana de mpv                                  |
| `⌥Tab`                  | Restaura o alterna las ventanas de la app activa                  |
| `Page Up` / `Page Down` | Scroll continuo en la ventana con foco (`scrollPagina.velocidad`) |
| `Ctrl+Cmd+R`            | Recargar Hammerspoon                                              |

## Rex

| Conf           | Archivo                  |
| -------------- | ------------------------ |
| Principal      | `~/.config/rex/init.lua` |
| Sesión de btop | `~/.config/rex/btop.sh`  |

**Remapeos**

| Tecla               | Acción                                          |
| ------------------- | ----------------------------------------------- |
| `Cmd+Shift+H/J/K/L` | Dividir: izquierda / abajo / arriba / derecha   |
| `Ctrl+Cmd+H/J/K/L`  | Redimensionar el panel                          |
| `Cmd+Shift+Y`       | yazi en un panel a la derecha                   |
| `Cmd+Shift+B`       | btop en su sesión                               |
| `Cmd+Shift+T`       | Reabrir lo último cerrado                       |
| `Cmd+P`             | Ir a cualquier sesión, tab o panel              |
| `Ctrl+Cmd+V`        | Modo copia por caracteres (con `Shift`: líneas) |

**Por defecto**

| Tecla                       | Acción                      |
| --------------------------- | --------------------------- |
| `Cmd+]` / `Cmd+[`           | Panel siguiente / anterior  |
| `Cmd+W` / `Shift+Cmd+Enter` | Cerrar / zoom del panel     |
| `Cmd+T` / `Cmd+1…9`         | Nueva tab / ir a la tab N   |
| `Shift+Cmd+]` / `[`         | Tab siguiente / anterior    |
| `Cmd+N` / `Cmd+K`           | Nueva sesión / cambiar      |
| `Cmd+↑` / `Cmd+↓`           | Prompt anterior / siguiente |
| `Cmd+F` / `Cmd+G`           | Buscar / siguiente          |
| `Shift+Cmd+P`               | Paleta de comandos          |
| `Cmd+/` / `Cmd+,`           | Barra lateral / ajustes     |
| `Shift+Cmd+C`               | Modo copia (teclas de Vim)  |

**Si falla**

| Síntoma              | Arreglo                           |
| -------------------- | --------------------------------- |
| Un atajo no responde | `rex config check` y `rex keymap` |

## zsh

| Conf              | Archivo                                                          |
| ----------------- | ---------------------------------------------------------------- |
| Principal         | `~/.zshrc`                                                       |
| Login             | `~/.zprofile`                                                    |
| Colores           | `~/.config/zsh/catppuccin_macchiato-zsh-syntax-highlighting.zsh` |
| Prompt (starship) | `~/.config/starship.toml`                                        |

**Teclas**

| Tecla               | Acción                                               |
| ------------------- | ---------------------------------------------------- |
| `Ctrl+F` / `Ctrl+D` | Buscar archivos / carpetas (ver fzf)                 |
| `Ctrl+R`            | Historial (atuin)                                    |
| `Tab`               | Acepta la sugerencia gris; tras espacio o `/`, lista |
| `**Tab`             | Autocompletar con fzf                                |

**Alias**

| Alias                                        | Hace                                               |
| -------------------------------------------- | -------------------------------------------------- |
| `cfg` / `scfg`                               | Editar / recargar `~/.zshrc`                       |
| `nvcfg` / `vcfg`                             | Editar la conf de nvim / vim                       |
| `h` `repos` `jrdev` `uni` `icloud` `.config` | Ir a esa carpeta                                   |
| `n` / `vsc`                                  | nvim / VS Code en la carpeta actual                |
| `nv` archivos…                               | abre los archivos en el nvim único de Rex          |
| `ls` `ll` `la` `lt`                          | `lsd`: normal, detalle, ocultos, árbol             |
| `rm`                                         | Papelera; sin `-r` ni `-f` (el real: `command rm`) |
| `l` `y` `top` `ld` `yt`                      | lazygit, yazi, btop, lazydocker, youtube-tui       |
| `b` / `f` / `tl` / `e`                       | bat / fzf / tldr / exit                            |
| `c` `cop` `a`                                | claude, copilot, agy                               |
| `gr` / `serve` / `pn`                        | `go run .` / `ng serve -o` / pnpm                  |

## fzf

| Conf                    | Archivo                    |
| ----------------------- | -------------------------- |
| Opciones y teclas       | `~/.zshrc` (sección 4)     |
| Qué lista y qué excluye | `~/.config/fzf/files.sh`   |
| Vista previa            | `~/.config/fzf/preview.sh` |
| Con qué abre `Enter`    | `~/.local/bin/abrir`       |

**Dentro de `Ctrl+F`** (en `Ctrl+D`, `Enter` hace `cd`)

| Tecla               | Acción                                     |
| ------------------- | ------------------------------------------ |
| `Enter`             | Abrir en nvim (PDF e imágenes en Preview)  |
| `Ctrl+P`            | Copiar la ruta                             |
| `Ctrl+O`            | Abrir en yazi                              |
| `Ctrl+R` / `Ctrl+T` | Buscar desde `~` / desde la carpeta actual |
| `Ctrl+Space`        | Pegar el nombre en la terminal             |
| `Ctrl+/`            | Vista previa                               |

**Si falla**

| Síntoma                      | Arreglo                                          |
| ---------------------------- | ------------------------------------------------ |
| No aparece un archivo        | Mira las exclusiones en `~/.config/fzf/files.sh` |
| `Ctrl+F` o `Ctrl+D` no abren | `scfg` o terminal nueva                          |

## zoxide, atuin y bat

| Conf  | Archivo                       |
| ----- | ----------------------------- |
| atuin | `~/.config/atuin/config.toml` |
| bat   | `~/.config/bat/themes/`       |

| Comando            | Hace                                      |
| ------------------ | ----------------------------------------- |
| `z nombre` / `z -` | Ir a una carpeta visitada / a la anterior |
| `zi`               | Elegir de una lista                       |
| `Ctrl+R`           | Historial (atuin)                         |
| `b archivo`        | Ver un archivo con colores                |

## yazi

| Conf             | Archivo                                    |
| ---------------- | ------------------------------------------ |
| Atajos           | `~/.config/yazi/keymap.toml`               |
| General          | `~/.config/yazi/yazi.toml`                 |
| Formato de fecha | `~/.config/yazi/init.lua`                  |
| Colores          | `~/.config/yazi/theme.toml`                |
| Plugins          | `~/.config/yazi/package.toml`              |
| Limpiar Office   | `~/.config/yazi/scripts/limpiar-office.sh` |

**Remapeos**

| Tecla               | Acción                                                         |
| ------------------- | -------------------------------------------------------------- |
| `Q` / `q`           | Salir y quedarse en la carpeta / volver a la de antes          |
| `gc` `gd` `gC` `gi` | Documents, Downloads, `~/.config`, iCloud                      |
| `f` / `F`           | Saltar con fzf / filtrar la lista                              |
| `cc` o `Ctrl+Y`     | Copiar el archivo (pegable en Finder)                          |
| `cp` o `Ctrl+P`     | Copiar la ruta                                                 |
| `cf` / `cn`         | Copiar el nombre sin / con extensión                           |
| `,m` / `,b`         | Ordenar por modificación / creación (mayúscula: nuevo primero) |
| `T`                 | Limpiar temporales de Office                                   |

**Por defecto**

| Tecla               | Acción                                          |
| ------------------- | ----------------------------------------------- |
| `h j k l`           | Moverse, entrar y salir de carpetas             |
| `H` / `L`           | Historial de carpetas atrás / adelante          |
| `gh` / `gt` / `Z`   | Home / papelera / zoxide                        |
| `Space` / `v`       | Marcar / selección múltiple                     |
| `y` `x` `p`         | Copiar, cortar, pegar                           |
| `d` / `D`           | Papelera / borrar **definitivamente**           |
| `a` / `r`           | Crear (termina en `/`: carpeta) / renombrar     |
| `s` / `S`           | Buscar por nombre / contenido                   |
| `.` / `cd`          | Ver ocultos / copiar ruta de la carpeta         |
| `,a` `,n` `,e` `,s` | Ordenar: alfabético, natural, extensión, tamaño |
| `tt` / `1…9`        | Nueva tab / ir a la tab N                       |

## Neovim

| Conf               | Archivo                                  |
| ------------------ | ---------------------------------------- |
| Atajos             | `~/.config/nvim/lua/config/keymaps.lua`  |
| Opciones           | `~/.config/nvim/lua/config/options.lua`  |
| Aviso a Karabiner  | `~/.config/nvim/lua/config/autocmds.lua` |
| Plugins            | `~/.config/nvim/lua/plugins/`            |
| Extras y lenguajes | `~/.config/nvim/lazyvim.json`            |
| Reglas de Markdown | `~/.config/nvim/markdownlint.jsonc`      |

**Remapeos**

| Tecla                        | Acción                                                  |
| ---------------------------- | ------------------------------------------------------- |
| `Caps`                       | Salir de insert, visual y menús (única forma)           |
| `Ctrl+H/J/K/L`               | Cambiar de ventana                                      |
| `⌥H/J/K/L`                   | Ventana crece a la izq. / abajo / arriba / der. (`⌥=` iguala) |
| `⌥J` / `⌥K` en insert/visual | Mover la línea abajo / arriba                           |
| `U`                          | Rehacer                                                 |
| `x` / `X`                    | Borrar un carácter sin copiarlo                         |
| `Tab`                        | Aceptar la sugerencia                                   |
| `Ctrl+/` o `<espacio>fd`     | Terminal en la carpeta del archivo (`Esc Esc`: normal)  |
| `<espacio>hh` `hf` `hl` `hb` | Historial: cambios, archivo, repo, línea                |
| `<espacio>gr`                | `go run .`                                              |
| `<espacio>at`                | Encender / apagar Copilot                               |
| `gs` en el explorador        | Cambiar el orden                                        |

**Buscar**

| Tecla                         | Acción                         |
| ----------------------------- | ------------------------------ |
| `<espacio><espacio>`          | Archivos (desde la raíz del repo) |
| `<espacio>/` / `<espacio>sw`  | Texto / palabra bajo el cursor |
| `<espacio>fr` / `<espacio>fp` | Recientes / proyectos          |
| `<espacio>e`                  | Explorador                     |
| `<espacio>sk`                 | Buscar un atajo                |

**Buffers y ventanas**

| Tecla                         | Acción                      |
| ----------------------------- | --------------------------- |
| `Shift+H` / `Shift+L`         | Buffer anterior / siguiente |
| `<espacio>,`                  | Elegir buffer               |
| `<espacio>bd` / `<espacio>bo` | Cerrar este / los otros     |
| `<espacio>-` / `<espacio>\|`  | Dividir abajo / derecha     |
| `<espacio>wd` / `<espacio>qq` | Cerrar ventana / salir      |
| `<espacio>1` … `<espacio>5`   | Ir a la tab 1 … 5 (números de arriba a la derecha; ocultos en el menú) |
| `gt` / `gT`                   | Tab siguiente / anterior    |

**Scratch notas** (`<espacio>S`, se guardan solas)

| Tecla                | Acción                                                  |
| -------------------- | ------------------------------------------------------- |
| `<espacio>S.`        | Nota rápida, una por proyecto (con número: otra nota). También `<espacio>.` |
| `<espacio>SS`        | Buscar entre todos los scratch                          |
| `<espacio>Sm`        | Nota global en markdown (la misma en cualquier carpeta) |

**Menú de `<espacio>`**: orden fijo (buscar, buffer, ventanas, tabs, código, git, historial, Copilot, scratch, ui, sesión, debug).
Ocultos pero activos: `<espacio><espacio>`, `<espacio>.`, `<espacio>1…5`, `` <espacio>` ``, `<espacio>-`, `<espacio>|`, `<espacio>l`, `<espacio>L`.
Se configura en `~/.config/nvim/lua/plugins/which-key.lua`.

**Código**

| Tecla                          | Acción                                        |
| ------------------------------ | --------------------------------------------- |
| `gd` / `gr` / `gI` / `gy`      | Definición, referencias, implementación, tipo |
| `K` / `gK`                     | Documentación / firma                         |
| `<espacio>ca` / `<espacio>cr`  | Acciones / renombrar                          |
| `<espacio>cf` / `<espacio>cd`  | Formatear / error de la línea                 |
| `]d` / `[d`                    | Diagnóstico siguiente / anterior              |
| `<espacio>xx`                  | Lista de diagnósticos                         |
| `gcc` / `gc` en visual         | Comentar                                      |
| `Ctrl+N` / `Ctrl+P` / `Ctrl+E` | Menú: siguiente, anterior, cerrar             |

**Git, IA y sistema**

| Tecla                                   | Acción                                      |
| --------------------------------------- | ------------------------------------------- |
| `<espacio>gg`                           | lazygit                                     |
| `<espacio>gb` / `<espacio>gB`           | Blame / abrir en GitHub                     |
| `<espacio>aa` / `<espacio>ax`           | Chat de Copilot / borrarlo (`Ctrl+S` envía) |
| `<espacio>cp` / `<espacio>um`           | Markdown: navegador / render en nvim        |
| `:Lazy` / `:LazyExtras` / `:Mason`      | Plugins / lenguajes / servidores            |

**Si falla**

| Síntoma                   | Arreglo                                            |
| ------------------------- | -------------------------------------------------- |
| No hay sugerencias grises | Copilot arranca apagado: `<espacio>at`             |
| Angular no autocompleta   | Necesita `angular.json` o `nx.json` en el proyecto |
| Falta un servidor         | `:Mason` y espera a que termine antes de cerrar    |
| `⌥L` escribe símbolos     | Rex → Ajustes → Option key = Left sends Alt        |

## Go

| Conf | Archivo                              |
| ---- | ------------------------------------ |
| LSP  | `~/.config/nvim/lua/plugins/lsp.lua` |

| Comando                      | Hace              |
| ---------------------------- | ----------------- |
| `go mod init nombre`         | Crear el proyecto |
| `gr` · `<espacio>gr` en nvim | `go run .`        |
| `go build` / `go test ./...` | Compilar / probar |

**Si falla**

| Síntoma                           | Causa                 |
| --------------------------------- | --------------------- |
| `expected 'package', found 'EOF'` | El archivo está vacío |
| El `import` desaparece al guardar | No se usaba           |
| No encuentra `go.mod`             | Falta `go mod init`   |

## Vim

| Conf      | Archivo    |
| --------- | ---------- |
| Principal | `~/.vimrc` |

**Operador + objeto**: `ci"` cambia entre comillas, `yap` copia el párrafo, `dd` borra la línea

| Tecla                     | Acción                                                      |
| ------------------------- | ----------------------------------------------------------- |
| `d` `c` `y` `v` `>` `gU`  | Borrar, cambiar, copiar, seleccionar, indentar, mayúsculas  |
| `iw` `ip` `i"` `i(` `i{`  | Dentro de palabra, párrafo, comillas… (`a`: incluye bordes) |
| `w` `b` `e` · `0` `^` `$` | Por palabras · inicio, primer carácter, fin                 |
| `gg` `G` `42G` `%`        | Inicio, fin, línea 42, par `()`                             |
| `f<c>` `t<c>` `;` `,`     | Buscar un carácter y repetir                                |
| `/texto` `n` `N` · `*`    | Buscar · palabra bajo el cursor                             |
| `Ctrl+D` / `Ctrl+U`       | Media página abajo / arriba                                 |
| `Ctrl+O` / `Ctrl+I`       | Volver / avanzar en los saltos                              |
| `i` `a` `I` `A` `o` `O`   | Entrar a insert                                             |
| `v` `V` `Ctrl+V`          | Visual: caracteres, líneas, bloque                          |
| `u` · `.`                 | Deshacer · repetir                                          |
| `J` · `~` · `r<c>`        | Unir líneas · mayúscula · reemplazar                        |
| `qa` … `q`, `@a`          | Grabar y reproducir una macro                               |
| `:%s/viejo/nuevo/g`       | Reemplazar en todo el archivo                               |
| `za` / `zR` / `zM`        | Plegar / abrir todo / cerrar todo                           |

## git, gh y lazygit

| Conf      | Archivo                                            |
| --------- | -------------------------------------------------- |
| git       | `~/.gitconfig`                                     |
| Ignorados | `~/.config/git/ignore`                             |
| gh        | `~/.config/gh/config.yml`                          |
| lazygit   | `~/Library/Application Support/lazygit/config.yml` |

**Alias**

| Alias                 | Hace                      |
| --------------------- | ------------------------- |
| `gs` / `ga`           | Estado / agregar todo     |
| `gc "…"` / `gca "…"`  | Commit / agregar y commit |
| `gp` / `gpull` / `gf` | Push / pull / fetch       |
| `gch` / `gbr` / `gcl` | Checkout / ramas / clonar |
| `gmr` / `grb`         | Merge / rebase            |
| `gl` / `gtree`        | Log / log gráfico         |

**lazygit** (`l`)

| Tecla           | Acción                            |
| --------------- | --------------------------------- |
| `1…5` / `Enter` | Cambiar de panel / ver el detalle |
| `Space` / `a`   | Stage de uno / de todos           |
| `c` · `P` / `p` | Commit · push / pull              |
| `?` / `q`       | Ayuda / salir                     |

## btop

| Conf      | Archivo                    |
| --------- | -------------------------- |
| Principal | `~/.config/btop/btop.conf` |

| Tecla           | Acción                                    |
| --------------- | ----------------------------------------- |
| `✦A` o `top`    | Abrir                                     |
| `1` `2` `3` `4` | Mostrar CPU, memoria, red, procesos       |
| `p`             | Siguiente preset                          |
| `←` `→` / `r`   | Cambiar columna de orden / invertir       |
| `f` / `e`       | Filtrar / ver como árbol                  |
| `t` / `k`       | Terminar / matar el proceso               |
| `q`             | Salir (con `Cmd+W` no guarda los cambios) |

## lazydocker

| Conf      | Archivo                                               |
| --------- | ----------------------------------------------------- |
| Principal | `~/Library/Application Support/lazydocker/config.yml` |

| Tecla     | Acción        |
| --------- | ------------- |
| `ld`      | Abrir         |
| `?` / `q` | Ayuda / salir |

## mpv y ver

| Conf                 | Archivo                     |
| -------------------- | --------------------------- |
| mpv                  | `~/.config/mpv/mpv.conf`    |
| Teclas de mpv        | `~/.config/mpv/input.conf`  |
| Abrir YouTube rápido | `~/.config/mpv/ytdl-rapido` |
| Comando `ver`        | `~/.local/bin/ver`          |

**`ver`**

| Comando                              | Acción                                    |
| ------------------------------------ | ----------------------------------------- |
| `ver`                                | Abre el enlace copiado, o lo pone en cola |
| `ver 'ENLACE'`                       | Igual, con comillas                       |
| `ver pausa` / `sigue` / `siguiente`  | Controlar la cola                         |
| `ver vol 60` / `ver cerrar`          | Volumen / cerrar y vaciar la cola         |
| iPhone: Compartir → Más → Ver en Mac | Lo manda a la Mac                         |

**Teclas de mpv**

| Tecla               | Acción                             |
| ------------------- | ---------------------------------- |
| `Space` / `f` / `q` | Pausa / pantalla completa / cerrar |
| `←` `→` / `↓` `↑`   | Saltar 5 s / 1 min                 |
| `[` `]` / `⌫`       | Velocidad / normal                 |
| `9` `0` / `m`       | Volumen / silenciar                |
| `<` `>` / `F8`      | Anterior y siguiente / ver la cola |
| `⇧T`                | Siempre encima                     |
| `c` / `G` `F`       | Subtítulos / agrandar y achicar    |

**Si falla**

| Síntoma                  | Arreglo                                                     |
| ------------------------ | ----------------------------------------------------------- |
| YouTube falla o tarda    | `brew update && brew upgrade yt-dlp`                        |
| _Ver en Mac_ no funciona | `rex server tailscale pair` y escanea el QR desde el iPhone |

## youtube-tui

| Conf      | Archivo                                 |
| --------- | --------------------------------------- |
| Principal | `~/.config/youtube-tui/main.yml`        |
| Teclas    | `~/.config/youtube-tui/keybindings.yml` |
| Páginas   | `~/.config/youtube-tui/pages.yml`       |
| Parches   | `~/.config/youtube-tui/parches/`        |

| Tecla               | Acción                  |
| ------------------- | ----------------------- |
| `yt`                | Abrir                   |
| `Ctrl+P` / `Ctrl+A` | Ver en mpv / solo audio |
| `y`                 | Copiar el enlace        |
| `:search` / `:feed` | Buscar / suscripciones  |
| `⌫` / `q`           | Volver / salir          |

## Claude y Copilot

| Conf                   | Archivo                     |
| ---------------------- | --------------------------- |
| Claude: instrucciones  | `~/.claude/CLAUDE.md`       |
| Claude: ajustes        | `~/.claude/settings.json`   |
| Copilot CLI            | `~/.config/github-copilot/` |

**Claude Code**

| Tecla    | Acción                                                                                |
| -------- | ------------------------------------------------------------------------------------- |
| `Caps`   | Salir de insert                                                                       |
| `Ctrl+C` | Interrumpir; si no hace nada, borra el prompt (`↑` lo recupera) y otra vez, salir     |
| `Ctrl+W` | Borrar la palabra anterior (en insert)                                                |
| `Ctrl+G` | Escribir el prompt en nvim (`:wq` vuelve con el texto, sin enviar)                    |

## Ghostty, fastfetch y mole

| Conf          | Archivo                                                              |
| ------------- | -------------------------------------------------------------------- |
| Ghostty       | `~/Library/Application Support/com.mitchellh.ghostty/config.ghostty` |
| fastfetch     | `~/.config/fastfetch/config.jsonc`                                   |
| mole: borrado | `~/.config/mole/clean-list.txt`                                      |
| mole: purga   | `~/.config/mole/purge_paths`                                         |

## dotfiles y Homebrew

| Conf            | Archivo                   |
| --------------- | ------------------------- |
| Qué se respalda | `~/dotfiles/manifest.txt` |
| Exclusiones     | `~/dotfiles/excludes.txt` |
| Programas       | `~/dotfiles/Brewfile`     |

| Comando                                                | Hace                           |
| ------------------------------------------------------ | ------------------------------ |
| `~/dotfiles/sync.sh`                                   | Copia la configuración al repo |
| `~/dotfiles/install.sh`                                | Restaura en una Mac nueva      |
| `brew update && brew upgrade --greedy && brew cleanup` | Actualiza todo                 |

<!-- vim: set foldlevel=0 nospell : -->
