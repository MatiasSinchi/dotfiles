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

    -- Grupo <espacio>S "scratch notas". Las notas se guardan solas en
    -- ~/.local/share/nvim/scratch. LazyVim ya trae <espacio>. (nota rápida, sigue
    -- funcionando pero oculta en el menú) y <espacio>S (selector); este último se
    -- desactiva aquí porque ahora S es un grupo y el selector pasa a <espacio>SS.
    { "<leader>S", false },
    {
      "<leader>S.",
      function()
        Snacks.scratch()
      end,
      desc = "Nota rápida (abrir/cerrar; con número, otra nota)",
    },
    {
      "<leader>SS",
      function()
        Snacks.scratch.select()
      end,
      desc = "Buscar scratch",
    },
    {
      "<leader>Sm",
      function()
        -- misma nota en cualquier carpeta o rama (la rápida es una por proyecto)
        Snacks.scratch({ name = "Notas", ft = "markdown", filekey = { cwd = false, branch = false } })
      end,
      desc = "Nota global (markdown)",
    },
  },
  opts = {
    -- Buscador de archivos (<leader><space>, <leader>ff): excluye carpetas pesadas
    -- (Library, Movies, go/pkg…). Lista en lua/config/excludes.lua; las exclusiones
    -- solo de ~ se aplican únicamente cuando la búsqueda empieza en el home.
    picker = {
      sources = {
        files = {
          config = function(opts)
            opts.exclude = vim.list_extend(
              vim.deepcopy(opts.exclude or {}),
              require("config.excludes").for_cwd(opts.cwd)
            )
            return opts
          end,
        },
      },
    },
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
