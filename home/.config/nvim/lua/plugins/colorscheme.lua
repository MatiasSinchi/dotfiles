-- Tema global: Catppuccin Macchiato
return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      flavour = "macchiato",
      -- Fondo más oscuro, igual al de la terminal (Rex)
      color_overrides = {
        macchiato = { base = "#16192a", mantle = "#16192a" },
      },
      -- Catppuccin pinta el separador de splits con `mantle`, que aquí es igual al
      -- fondo: los splits quedaban sin borde y los números de una ventana se
      -- pegaban al texto de la vecina. Se usa un gris visible.
      custom_highlights = function(colors)
        return {
          WinSeparator = { fg = colors.surface2 },
        }
      end,
    },
  },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "catppuccin-macchiato" },
  },
}
