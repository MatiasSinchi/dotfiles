-- Angular Language Server solo en proyectos Angular (los que tienen angular.json o nx.json).
-- Antes arrancaba en cualquier archivo TypeScript (root=nil) y gastaba ~250 MB por nvim.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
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
