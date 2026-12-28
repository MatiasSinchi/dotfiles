return {
  {
    "okuuva/auto-save.nvim",
    -- Desactivado: se guarda solo con :w. Al cerrar con cambios sin guardar, nvim
    -- pregunta (opción confirm en options.lua). Para reactivarlo: enabled = true.
    enabled = false,
    opts = {
      enabled = true,
    },
    init = function()
      -- El autoguardado no formatea en ningún lenguaje: el formateo creaba un cambio
      -- nuevo después de deshacer (se perdía el rehacer) y en Go borraba imports
      -- aún sin usar. Al guardar a mano (:w) se sigue formateando.
      local group = vim.api.nvim_create_augroup("autosave_no_format", { clear = true })
      local previous = {}

      vim.api.nvim_create_autocmd("User", {
        group = group,
        pattern = "AutoSaveWritePre",
        callback = function(ev)
          local buf = ev.data.saved_buffer
          previous[buf] = { value = vim.b[buf].autoformat }
          vim.b[buf].autoformat = false
        end,
      })

      vim.api.nvim_create_autocmd("User", {
        group = group,
        pattern = "AutoSaveWritePost",
        callback = function(ev)
          local buf = ev.data.saved_buffer
          if previous[buf] then
            vim.b[buf].autoformat = previous[buf].value
            previous[buf] = nil
          end
        end,
      })
    end,
  },
}
