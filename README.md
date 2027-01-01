# dotfiles

Mi entorno de macOS: **teclado primero, terminal en el centro y todo en Catppuccin Macchiato**.
Lo publico como respaldo y documentación para mí, y para que quien quiera pueda revisarlo y sugerir mejoras.

```
Karabiner  →  Hammerspoon  →  Raycast  →  Rex  →  zsh  →  TUIs
 teclas        atajos Hyper    lanzador    terminal  shell   nvim, yazi, btop, mpv…
```

| Capa | Qué resuelve |
| --- | --- |
| **Karabiner** | Caps Lock es solo `Esc`; Cmd derecho pasa a ser `✦` (Hyper); `⌥ + HJKL` son flechas |
| **Hammerspoon** | Atajos `✦` para abrir cada herramienta en su propia sesión (`✦B` btop, `✦F` yazi, `✦V` nvim, `✦Y` mpv) y ajuste de resolución de la pantalla integrada |
| **Raycast** | Lanzador, gestión de ventanas y control de Spotify |
| **Rex** | Terminal con sesiones: cada herramienta vive en la suya y se trae al frente |
| **zsh** | Shell con prompt, historial y navegación inteligentes |
| **TUIs** | Editor, archivos, monitor, git, Docker y video, todo desde la terminal |

## Herramientas y sus configuraciones

### Teclado y sistema

| Herramienta | Para qué la uso | Configuración |
| --- | --- | --- |
| [Karabiner-Elements](https://karabiner-elements.pqrs.org/) | Remapeo de teclas | [`karabiner.json`](home/.config/karabiner/karabiner.json) |
| [Hammerspoon](https://www.hammerspoon.org/) | Atajos globales y automatizaciones en Lua | [`init.lua`](home/.hammerspoon/init.lua) |
| [Raycast](https://www.raycast.com/) | Lanzador y ventanas | no versionado (ver [aquí](#no-versionado-a-propósito)) |
| [Rex](home/.config/rex) | Terminal con sesiones | [`~/.config/rex`](home/.config/rex) |
| [Ghostty](https://ghostty.org/) | Terminal alternativa (hoy uso Rex) | [`config.ghostty`](home/Library/Application%20Support/com.mitchellh.ghostty/config.ghostty), [tema](home/.config/ghostty/themes) |

### Shell

| Herramienta | Para qué la uso | Configuración |
| --- | --- | --- |
| [zsh](https://www.zsh.org/) + [oh-my-zsh](https://ohmyz.sh/) | Shell, alias y la función `audio` (selector de salida de audio con fzf) | [`.zshrc`](home/.zshrc), [resaltado de sintaxis](home/.config/zsh) |
| [Starship](https://starship.rs/) | Prompt | [`starship.toml`](home/.config/starship.toml) |
| [fzf](https://github.com/junegunn/fzf) | Búsqueda difusa de archivos y carpetas | [`~/.config/fzf`](home/.config/fzf) |
| [atuin](https://atuin.sh/) | Historial del shell buscable | [`config.toml`](home/.config/atuin/config.toml) |
| [zoxide](https://github.com/ajeetdsouza/zoxide), [bat](https://github.com/sharkdp/bat), [lsd](https://github.com/lsd-rs/lsd) | `cd` inteligente, `cat` y `ls` modernos | en el [`.zshrc`](home/.zshrc) |

### Editor y desarrollo

| Herramienta | Para qué la uso | Configuración |
| --- | --- | --- |
| [Neovim](https://neovim.io/) con [LazyVim](https://www.lazyvim.org/) | Editor principal. Extras de Go, TypeScript, Python, Markdown, JSON, YAML y TOML; Copilot solo cuando lo enciendo; explorador con orden propio; notas rápidas | [`~/.config/nvim`](home/.config/nvim) |
| [Git](https://git-scm.com/) + [delta](https://github.com/dandavison/delta) | Control de versiones con diffs legibles | [`.gitconfig`](home/.gitconfig), [`ignore`](home/.config/git/ignore) |
| [gh](https://cli.github.com/) y [lazygit](https://github.com/jesseduffield/lazygit) | GitHub y git en TUI | [`config.yml`](home/.config/gh/config.yml) |
| [lazydocker](https://github.com/jesseduffield/lazydocker) | Docker en TUI | sin configuración propia |
| [Claude Code](https://claude.com/claude-code) | Asistente de código en la terminal | [`settings.json`](home/.claude/settings.json) |

### Archivos, monitor y utilidades

| Herramienta | Para qué la uso | Configuración |
| --- | --- | --- |
| [yazi](https://yazi-rs.github.io/) | Explorador de archivos | [`~/.config/yazi`](home/.config/yazi) |
| [btop](https://github.com/aristocratos/btop) | Monitor del sistema | [`~/.config/btop`](home/.config/btop) |
| [fastfetch](https://github.com/fastfetch-cli/fastfetch) | Información del sistema en la terminal | [`~/.config/fastfetch`](home/.config/fastfetch) |
| [Mole](https://github.com/tw93/Mole) | Limpieza del Mac | [`~/.config/mole`](home/.config/mole) |

### Video

| Herramienta | Para qué la uso | Configuración |
| --- | --- | --- |
| [mpv](https://mpv.io/) + [yt-dlp](https://github.com/yt-dlp/yt-dlp) | Ver YouTube y Twitch sin navegador y con poco consumo | [`~/.config/mpv`](home/.config/mpv), [`ytdl-rapido`](home/.config/mpv/ytdl-rapido) |
| [`ver`](home/.local/bin/ver) | Comando propio: abre un enlace de YouTube o Twitch en mpv y lo controla | [`ver`](home/.local/bin/ver), [`abrir`](home/.local/bin/abrir) |
| [youtube-tui](https://github.com/Siriusmart/youtube-tui) | YouTube en la terminal | [`~/.config/youtube-tui`](home/.config/youtube-tui) |

Todos los programas instalados están en el [`Brewfile`](Brewfile).

## Mac nueva

Requisitos: macOS con acceso a internet y una cuenta de GitHub.

1. **Homebrew, git y gh**

   ```sh
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   brew install git gh && gh auth login
   ```

2. **Clonar el repo**

   ```sh
   gh repo clone MatiasSinchi/dotfiles ~/dotfiles
   ```

3. **Programas** (tarda un rato)

   ```sh
   brew bundle --file=~/dotfiles/Brewfile
   ```

4. **Lo que no instala Homebrew** (debe ir antes de restaurar, porque `.zshrc` lo usa)

   ```sh
   # oh-my-zsh, sin que reemplace el .zshrc
   RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
   git clone https://github.com/zsh-users/zsh-syntax-highlighting ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting
   # atuin (el .zshrc carga ~/.atuin/bin/env)
   curl --proto '=https' --tlsv1.2 -LsSf https://setup.atuin.sh | sh
   ```

5. **Restaurar la configuración**

   ```sh
   ~/dotfiles/install.sh
   ```

   Lo que ya existía se guarda antes en `~/dotfiles-backup-<fecha>`.

6. **Pasos manuales**
   - Abrir Karabiner-Elements y Hammerspoon y concederles los permisos de accesibilidad y monitoreo de entrada que pida macOS; luego reiniciar Karabiner y recargar Hammerspoon.
   - Raycast: *Settings → Advanced → Import* con el export `.rayconfig` (se guarda aparte y pide la contraseña del export).
   - Abrir una terminal nueva para que cargue el `.zshrc`. Si usas Angular, el comando `ng` que carga el `.zshrc` sale de `pnpm add -g @angular/cli`.

## Cómo funciona este repo

- [`home/`](home) es un espejo de `$HOME`, solo con lo listado en [`manifest.txt`](manifest.txt).
- [`Brewfile`](Brewfile) son los programas instalados (`brew bundle`).
- [`sync.sh`](sync.sh) copia del sistema al repo (úsalo antes de cada commit). Usa `--delete`: lo que borres en el sistema también desaparece del repo.
- [`install.sh`](install.sh) hace lo contrario, del repo al sistema (Mac nueva); respalda lo que reemplaza en `~/dotfiles-backup-<fecha>`.
- [`excludes.txt`](excludes.txt) son los patrones que nunca se copian (`.DS_Store`, `*.bak*`, `node_modules`…).

### Flujo de trabajo

```sh
~/dotfiles/sync.sh && git -C ~/dotfiles add -A && git -C ~/dotfiles commit -m "qué cambié"
```

### No versionado (a propósito)

`raycast/*.rayconfig` (export cifrado, se guarda aparte), `gh/hosts.yml`, `atuin/atuin-receipt.json`, claves de atuin, `~/Library/Application Support/rex` (estado/runtime), backups `*.bak*` de Karabiner y la caché de suscripciones de youtube-tui.
