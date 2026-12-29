# dotfiles

Karabiner -> Hammerspoon -> Raycast -> Rex -> zsh -> TUIs.

- `home/` espejo de `$HOME` (solo lo listado en `manifest.txt`)
- `raycast/` export `.rayconfig` (cifrado con contraseña; **guárdala en tu gestor de contraseñas**)
- `hoja-de-atajos.md` atajos y rutas de configuración por app (copia; la original está en iCloud, `Personal/`)
- `Brewfile` programas instalados (`brew bundle`)
- `sync.sh` sistema -> repo (úsalo antes de cada commit)
- `install.sh` repo -> sistema (Mac nueva; respalda lo reemplazado en `~/dotfiles-backup-<fecha>`)

## Flujo

    ~/dotfiles/sync.sh && git -C ~/dotfiles add -A && git -C ~/dotfiles commit -m "qué cambié"

## Mac nueva

    brew install git gh && gh auth login
    gh repo clone dotfiles ~/dotfiles && ~/dotfiles/install.sh
    brew bundle --file=~/dotfiles/Brewfile
    # Raycast: Settings > Advanced > Import (raycast/raycast.rayconfig)

## No versionado (a propósito)

`gh/hosts.yml`, `atuin/atuin-receipt.json`, claves de atuin, `~/Library/Application Support/rex` (estado/runtime), backups `*.bak*` de Karabiner.
