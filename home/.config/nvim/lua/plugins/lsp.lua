-- Angular Language Server solo en proyectos Angular (los que tienen angular.json o nx.json).
-- Antes arrancaba en cualquier archivo TypeScript (root=nil) y gastaba ~250 MB por nvim.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      -- Sin inlay hints en Go: gopls muestra "getting file for InlayHint: context canceled"
      -- cuando el archivo cambia antes de responder. ("vue" ya venía excluido por LazyVim)
      inlay_hints = { exclude = { "vue", "go" } },
      servers = {
        -- Libera Ctrl+K en insert: Caps+K sale de insert y sube (ver config/keymaps.lua).
        -- La firma de la función sigue en gK (modo normal).
        ["*"] = { keys = { { "<c-k>", false, mode = "i" } } },
        angularls = {
          root_dir = function(bufnr, on_dir)
            local root = vim.fs.root(bufnr, { "angular.json", "nx.json" })
            if root then
              on_dir(root)
            end
          end,
        },
      },
    },
  },
}
