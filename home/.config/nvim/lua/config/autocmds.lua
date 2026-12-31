-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Karabiner: Option+H/J/K/L se convierten en flechas en todo el sistema, salvo cuando
-- nvim está activo en Rex. Nvim avisa con la variable "in_nvim" de Karabiner
-- (la regla "Rex + nvim: Option+HJKL pasan..." está en karabiner.json).
-- Así <A-j/k> mueven líneas en nvim y siguen siendo flechas en el shell.
local karabiner_cli = "/opt/homebrew/bin/karabiner_cli"
if vim.fn.executable(karabiner_cli) == 1 then
  local group = vim.api.nvim_create_augroup("karabiner_in_nvim", { clear = true })
  -- Solo cuenta un nvim con interfaz (TUI). Un `nvim --headless` (scripts, pruebas)
  -- no debe tocar la variable: al salir la ponía en 0 y Option+HJKL volvían a ser
  -- flechas aunque tu nvim real siguiera abierto.
  local function has_ui()
    return #vim.api.nvim_list_uis() > 0
  end
  local focused = false -- este nvim cree tener el foco (para no apagar la variable si otro nvim la usa)
  local function set_in_nvim(value, sync)
    local cmd = { karabiner_cli, "--set-variables", '{"in_nvim":' .. value .. "}" }
    if sync then
      vim.fn.system(cmd) -- al salir hay que esperar a que termine
    else
      vim.fn.jobstart(cmd, { detach = true })
    end
  end
  vim.api.nvim_create_autocmd({ "VimEnter", "FocusGained", "VimResume" }, {
    group = group,
    callback = function()
      if has_ui() then
        focused = true
        set_in_nvim(1)
      end
    end,
  })
  vim.api.nvim_create_autocmd({ "FocusLost", "VimSuspend" }, {
    group = group,
    callback = function()
      if has_ui() then
        focused = false
        set_in_nvim(0)
      end
    end,
  })
  vim.api.nvim_create_autocmd("VimLeavePre", {
    group = group,
    callback = function()
      if has_ui() and focused then
        set_in_nvim(0, true)
      end
    end,
  })
  -- Cuando abres nvim sin archivo, LazyVim carga autocmds.lua en VeryLazy
  -- (después de VimEnter), así que el autocmd VimEnter no llega a dispararse.
  if vim.v.vim_did_enter == 1 and has_ui() then
    focused = true
    set_in_nvim(1)
  end
end

-- PDF e imágenes: lo que se abra en nvim (explorador de snacks, :e, buscador, etc.)
-- se abre en Preview de Apple y el buffer binario se descarta.
-- SVG queda fuera a propósito: es texto y se edita en nvim.
vim.api.nvim_create_autocmd("BufReadPost", {
  pattern = {
    "*.pdf",
    "*.png", "*.jpg", "*.jpeg", "*.gif", "*.webp", "*.heic",
    "*.heif", "*.bmp", "*.tif", "*.tiff", "*.avif", "*.ico",
  },
  callback = function(ev)
    local file = vim.fn.fnamemodify(ev.file, ":p")
    vim.schedule(function()
      vim.fn.jobstart({ "open", "-a", "Preview", file }, { detach = true })
      if vim.api.nvim_buf_is_valid(ev.buf) then
        vim.api.nvim_buf_delete(ev.buf, { force = true })
      end
    end)
  end,
})

-- Pliegues al abrir un archivo desde la terminal (nvim archivo, Ctrl+F): LazyVim los calcula
-- antes de que treesitter esté listo y quedan vacíos. Se recalculan una vez al terminar de cargar.
vim.schedule(function()
  if vim.wo.foldmethod == "expr" then
    vim.cmd("silent! normal! zx")
  end
end)
-- hoja-de-atajos.md se abre con cada app plegada (última línea del archivo). Al pasar a otro
-- archivo en la misma ventana (gf), se vuelve al valor de LazyVim para que no salga plegado.
vim.api.nvim_create_autocmd("BufWinLeave", {
  pattern = "hoja-de-atajos.md",
  callback = function() vim.wo.foldlevel = 99 end,
})
-- Al volver a la hoja, o si cambia por fuera mientras está abierta, se recalculan sus pliegues
vim.api.nvim_create_autocmd({ "BufWinEnter", "FileChangedShellPost" }, {
  pattern = "hoja-de-atajos.md",
  callback = function()
    vim.schedule(function() vim.cmd("silent! normal! zx") end)
  end,
})
