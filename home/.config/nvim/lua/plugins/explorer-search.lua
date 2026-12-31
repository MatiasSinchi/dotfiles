-- Búsqueda del explorador de snacks (tecla / dentro del explorador).
-- Por defecto corre `fd` sobre toda la carpeta raíz del explorador sin excluir nada:
-- abierto en ~ recorre Library, node_modules, cachés… y la Mac se pone lenta.
-- Las exclusiones viven en lua/config/excludes.lua (compartidas con el buscador de
-- archivos) y deben mantenerse sincronizadas con fzf (~/.config/fzf/files.sh).
local excludes = require("config.excludes")

return {
  "folke/snacks.nvim",
  opts = function()
    local explorer = require("snacks.picker.source.explorer")
    if explorer._search_with_excludes then
      return
    end
    explorer._search_with_excludes = true

    local search = explorer.search
    explorer.search = function(opts, ctx)
      opts = Snacks.picker.util.shallow_copy(opts)
      opts.exclude = vim.list_extend(vim.deepcopy(opts.exclude or {}), excludes.for_cwd(ctx.filter.cwd))
      return search(opts, ctx)
    end
  end,
}
