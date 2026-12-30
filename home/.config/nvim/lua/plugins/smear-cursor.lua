-- Estela animada al mover el cursor (extra: ui.smear-cursor)
return {
  "sphamba/smear-cursor.nvim",
  optional = true, -- solo aplica si el extra está activado
  opts = {
    cursor_color = "#c6a0f6", -- mauve (Catppuccin Macchiato)
    stiffness = 0.8, -- más alto = la cabeza llega antes
    trailing_stiffness = 0.6, -- más bajo = estela más larga
  },
}
