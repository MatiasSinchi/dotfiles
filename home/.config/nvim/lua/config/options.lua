-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Copilot como texto gris (ghost text) en la línea, estilo VS Code,
-- en vez de como ítem dentro del menú de blink.cmp
vim.g.ai_cmp = false

-- Guardado manual (:w). Sin autowrite: LazyVim lo trae activado y guarda solo al
-- cambiar de archivo con Ctrl+^, :make, :! y similares.
vim.opt.autowrite = false
-- Al cerrar (:q, :qa, cerrar un buffer) con cambios sin guardar, nvim pregunta
-- si guardar, descartar o cancelar en vez de solo dar error. :q! cierra sin preguntar.
vim.opt.confirm = true
