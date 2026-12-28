-- Búsqueda del explorador de snacks (tecla / dentro del explorador).
-- Por defecto corre `fd` sobre toda la carpeta raíz del explorador sin excluir nada:
-- abierto en ~ recorre Library, node_modules, cachés… y la Mac se pone lenta.
-- Se usan las mismas exclusiones que fzf (~/.config/fzf/files.sh): si cambias una
-- lista, cambia también la otra.
local always = {
  ".git", "node_modules", "Library", ".Trash",
  ".cache", ".npm", ".nvm", ".pnpm-store",
  ".gradle", ".pub-cache", ".docker", ".oh-my-zsh",
  "flutter", ".DS_Store",
}

-- Solo cuando la búsqueda empieza en ~ ("/" delante = solo en la raíz de la búsqueda)
local only_home = {
  "/.local", "/.tldrc", "/.vscode", "/.codex",
  "/.dotnet", "/.p2", "/.m2", "/.claude",
  "/.venvs", "/.sqldeveloper", "/.oraclesqldeveloperdatamodeler",
  "/Movies", "/Applications",
}

return {
  "folke/snacks.nvim",
  opts = function()
    local explorer = require("snacks.picker.source.explorer")
    if explorer._search_with_excludes then
      return
    end
    explorer._search_with_excludes = true

    local home = vim.fs.normalize(vim.uv.os_homedir())
    local search = explorer.search
    explorer.search = function(opts, ctx)
      opts = Snacks.picker.util.shallow_copy(opts)
      local exclude = vim.list_extend(vim.deepcopy(opts.exclude or {}), always)
      if vim.fs.normalize(ctx.filter.cwd or "") == home then
        vim.list_extend(exclude, only_home)
      end
      opts.exclude = exclude
      return search(opts, ctx)
    end
  end,
}
