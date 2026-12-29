-- Markdown: menos ruido y vista previa estilo GitHub.
--
--   <espacio>cp  vista previa en el navegador (markdown-preview.nvim)
--   <espacio>um  activar/desactivar el render dentro de nvim (render-markdown.nvim)
--
-- Las advertencias vienen de markdownlint; las reglas que se ignoran están en
-- ~/.config/nvim/markdownlint.jsonc.
local markdownlint_config = vim.fn.stdpath("config") .. "/markdownlint.jsonc"

return {
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters = {
        ["markdownlint-cli2"] = {
          -- "-" = leer el buffer por stdin (igual que el valor por defecto del plugin)
          args = { "--config", markdownlint_config, "-" },
        },
      },
    },
  },
  {
    -- Autofix al guardar: usa las mismas reglas
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters = {
        ["markdownlint-cli2"] = {
          prepend_args = { "--config", markdownlint_config },
        },
      },
    },
  },
  {
    -- Sin borde superior ni inferior en las tablas: el inferior se dibuja en la línea en
    -- blanco de abajo, que queda fuera del pliegue y se ve suelto al plegar (za, zM).
    "MeanderingProgrammer/render-markdown.nvim",
    opts = { pipe_table = { border_enabled = false } },
  },
}
