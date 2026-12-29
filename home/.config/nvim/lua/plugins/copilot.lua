return {
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    opts = {
      -- El modelo por defecto del plugin (gpt-5-mini) no existe en tu plan.
      -- El plugin deduplica por nombre y se queda con el id con fecha,
      -- así que "gpt-4.1" a secas no lo encuentra.
      -- Para ver y cambiar de modelo: :CopilotChatModels
      model = "gpt-4.1-2025-04-14",
      -- Por defecto el chat solo ve el texto que seleccionas (modo visual).
      -- Así también ve el archivo abierto en el editor de la izquierda.
      resources = { "selection", "buffer:active" },
      -- Ctrl+L borraba el chat, y es la tecla de moverse a la ventana derecha.
      -- Para borrarlo: <espacio>ax
      mappings = { reset = { normal = "", insert = "" } },
    },
  },

  -- Copilot (sugerencias en gris) apagado por defecto: su servidor consume 130-220 MB
  -- por cada nvim abierto. Se enciende solo cuando lo necesitas con <espacio>at
  -- (y se apaga con la misma tecla). El chat de Copilot (<espacio>aa) no depende de esto.
  {
    "zbirenbaum/copilot.lua",
    -- El extra de LazyVim lo carga en BufReadPost; aquí se quita para que no arranque solo.
    event = function()
      return {}
    end,
    init = function()
      vim.keymap.set("n", "<leader>at", function()
        if vim.g.copilot_activo then
          vim.g.copilot_activo = false
          require("copilot.command").disable()
          vim.notify("Copilot apagado", vim.log.levels.INFO)
        else
          vim.g.copilot_activo = true
          if package.loaded["copilot"] then
            require("copilot.command").enable()
          else
            -- primera vez en esta sesión: cargar el plugin ya lo inicia
            require("lazy").load({ plugins = { "copilot.lua" } })
          end
          vim.notify("Copilot encendido", vim.log.levels.INFO)
        end
      end, { desc = "Toggle Copilot (sugerencias)" })
    end,
  },
}
