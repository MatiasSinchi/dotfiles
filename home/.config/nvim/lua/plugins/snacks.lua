-- Dashboard minimalista: solo el oso y el título MatysVim
-- Colores: Catppuccin Macchiato
local function set_hl()
  vim.api.nvim_set_hl(0, "MatysBear", { fg = "#b7bdf8" }) -- lavender
  vim.api.nvim_set_hl(0, "MatysTitle", { fg = "#c6a0f6", bold = true }) -- mauve
end
set_hl()
vim.api.nvim_create_autocmd("ColorScheme", { callback = set_hl })

local bear = [[
⠀⠀⠀⠀⠀⠀⠀⣀⣠⣤⣤⣤⣀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⣤⣤⣤⣄⣀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⣠⣶⠟⠛⠉⠉⠉⠉⠙⠻⢷⣦⡀⠀⠀⠀⠀⠀⠀⢀⣴⡾⠛⠋⠉⠉⠉⠉⠛⠿⣶⣄⠀⠀⠀⠀
⠀⠀⢀⣾⠟⠁⣀⣴⡶⠿⠿⠷⣶⣄⠀⠙⢿⣄⠀⠀⠀⠀⣰⡿⠋⢀⣠⣶⠾⠿⠿⢶⣦⡀⠈⠻⣧⡀⠀⠀
⠀⢀⣿⠃⠀⣴⡟⠁⠀⠀⠀⠀⠀⠙⣷⡄⠈⣿⣆⣀⣀⣸⡿⠀⢠⡾⠋⠀⠀⠀⠀⠀⠈⢻⣦⠀⢹⣷⠀⠀
⠀⢸⣿⠀⢸⣿⠀⠀⠀⠀⠀⢀⣠⣴⠿⠓⠀⠈⠉⠉⠉⠉⠁⠀⠻⢷⣦⣄⠀⠀⠀⠀⠀⠀⣿⡆⠀⣿⡄⠀
⠀⠸⣿⠀⠸⣿⡀⠀⠀⣠⣶⠟⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠙⠿⣦⡀⠀⠀⢀⣿⠇⢀⣿⠁⠀
⠀⠀⢻⣇⠀⠹⣷⣤⣾⣿⣶⢶⣶⡶⣶⣤⣀⠀⠀⠀⠀⠀⠀⣠⣤⡶⣶⣶⡶⣾⣿⣦⣤⣿⠏⢀⣼⡏⠀⠀
⠀⠀⠀⠻⣷⣄⣨⣿⠟⠁⠀⢸⣿⡇⠀⠈⠛⢷⣄⠀⠀⣴⡿⠋⠁⠀⣿⣿⡇⠀⠉⠻⣿⡁⣠⡾⠋⠀⠀⠀
⠀⠀⠀⠀⠈⣹⡿⠁⠀⠀⠀⣿⣿⣿⠀⠀⠀⠈⢿⣆⣼⡟⠀⠀⠀⠀⣿⣿⡇⠀⠀⠀⠘⣿⡏⠀⠀⠀⠀⠀
⠀⠀⠀⠀⢀⣿⠇⠀⠀⠀⠀⣿⣿⣿⠀⠀⠀⠀⠘⣿⣿⠀⠀⠀⠀⠀⣿⣿⡇⠀⠀⠀⠀⢸⣷⠀⠀⠀⠀⠀
⠀⠀⠀⠀⢸⣿⡆⠀⠀⠀⠀⣿⣿⣿⠀⠀⠀⠀⢠⣿⣿⠀⠀⠀⠀⠀⣿⣿⡇⠀⠀⠀⠀⢸⣿⠀⠀⠀⠀⠀
⠀⠀⠀⠀⢸⣿⣷⡀⠀⠀⠀⣿⣿⣿⠀⠀⠀⢀⣾⠏⢻⣧⠀⠀⠀⠀⣿⣿⡇⠀⠀⠀⢠⣿⣿⠇⠀⠀⠀⠀
⠀⠀⠀⠀⢸⣿⠘⢿⣦⡀⠀⢸⣿⡇⠀⢀⣤⡿⠃⠀⠀⠙⢷⣄⡀⠀⣿⣿⡇⠀⣀⣴⠟⢱⣿⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⣿⡶⠶⠿⠿⣿⣾⠿⠷⠿⠿⣿⡶⠶⠶⠶⠶⣶⣿⠿⠷⠿⠿⣷⣿⠿⠷⠶⣾⡟⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠘⣿⡄⢀⣼⠏⢿⡆⠀⠀⢠⡿⣿⠀⠀⠀⢀⡿⣿⡄⠀⠀⢰⡏⠹⣧⡀⣰⡿⠁⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠘⢿⣾⠃⠀⠘⣷⠀⠀⣾⠃⢸⡇⠀⠀⣸⠇⠸⣧⠀⢀⣿⠁⠀⢘⣿⡟⠁⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠈⠻⣷⣄⠀⢹⣇⢸⡟⠀⠀⣿⡀⢠⡿⠀⠀⢻⡆⣼⠇⢀⣴⡿⠋⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠛⢷⣦⣿⣿⠁⠀⠀⢸⣇⣼⠇⠀⠀⠘⣿⣿⣶⠿⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠛⠻⠿⣶⣶⣶⣿⣿⣶⣶⡶⠿⠟⠋⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀]]

local title = [[
██▄ ▄██        ██        █▀          ██   ██ ▀██▀ ██▄ ▄██
██▀█▀██ ▀▀▀█▄ ▀██▀ ██ ██    ▄█▀▀▀    ██   ██  ██  ██▀█▀██
██   ██ ▄█▀██  ██  ▀█▄██     ▀▀█▄    ▀█▄ ▄█▀  ██  ██   ██
▀▀   ▀▀  ▀▀▀▀   ▀▀ ▄▄▄█▀    ▀▀▀▀       ▀▀▀   ▀▀▀▀ ▀▀   ▀▀]]

return {
  "folke/snacks.nvim",
  keys = {
    -- <espacio><espacio>: buscar archivos siempre desde la raíz del repositorio (.git).
    -- Por defecto LazyVim usa la raíz del LSP, que en monorepos o subproyectos
    -- (angular.json, go.mod, etc.) es una subcarpeta. Sin .git, cae a esa raíz.
    {
      "<leader><space>",
      function()
        Snacks.picker.files({ cwd = LazyVim.root.git() })
      end,
      desc = "Find Files (raíz del repo)",
    },
  },
  opts = {
    -- nvim . ya no abre el explorador solo (<leader>e sigue funcionando).
    -- Para volver al comportamiento anterior: replace_netrw = true.
    explorer = { replace_netrw = false },
    dashboard = {
      -- Desactivado: nvim sin archivo abre un buffer vacío.
      -- Para ver el oso otra vez: enabled = true.
      enabled = false,
      sections = {
        { text = { { bear, hl = "MatysBear" } }, align = "center", padding = 2 },
        { text = { { title, hl = "MatysTitle" } }, align = "center" },
      },
    },
  },
}
