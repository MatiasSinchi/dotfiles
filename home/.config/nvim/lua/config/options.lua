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

-- `nvim .` (o `nvim carpeta`) abre un buffer vacío en vez del listado de netrw.
-- Se entra a la carpeta (cd) para que los buscadores partan de ahí.
-- Va aquí y no en autocmds.lua porque ese archivo carga después de VimEnter.
vim.api.nvim_create_autocmd("VimEnter", {
  group = vim.api.nvim_create_augroup("empty_buffer_on_dir", { clear = true }),
  callback = function()
    if vim.fn.argc() ~= 1 then
      return
    end
    local dir = vim.fn.argv(0)
    if vim.fn.isdirectory(dir) == 0 then
      return
    end
    local old = vim.api.nvim_get_current_buf()
    vim.cmd.cd(vim.fn.fnameescape(vim.fn.fnamemodify(dir, ":p")))
    vim.cmd.enew()
    if vim.api.nvim_buf_is_valid(old) and old ~= vim.api.nvim_get_current_buf() then
      vim.api.nvim_buf_delete(old, { force = true })
    end
  end,
})
