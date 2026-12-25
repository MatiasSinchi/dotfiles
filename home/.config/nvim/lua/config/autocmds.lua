-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Karabiner: Ctrl+H/J/K/L se convierten en flechas en todo el sistema, salvo cuando
-- nvim está activo en Rex. Nvim avisa con la variable "in_nvim" de Karabiner
-- (la regla "Rex + nvim: Ctrl+HJKL pasan..." está en karabiner.json).
-- Así <C-h/j/k/l> mueven entre ventanas en nvim y siguen siendo flechas en el shell.
local karabiner_cli = "/opt/homebrew/bin/karabiner_cli"
if vim.fn.executable(karabiner_cli) == 1 then
  local group = vim.api.nvim_create_augroup("karabiner_in_nvim", { clear = true })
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
    callback = function() set_in_nvim(1) end,
  })
  vim.api.nvim_create_autocmd({ "FocusLost", "VimSuspend" }, {
    group = group,
    callback = function() set_in_nvim(0) end,
  })
  vim.api.nvim_create_autocmd("VimLeavePre", {
    group = group,
    callback = function() set_in_nvim(0, true) end,
  })
  -- Cuando abres nvim sin archivo, LazyVim carga autocmds.lua en VeryLazy
  -- (después de VimEnter), así que el autocmd VimEnter no llega a dispararse.
  if vim.v.vim_did_enter == 1 and #vim.api.nvim_list_uis() > 0 then
    set_in_nvim(1)
  end
end
