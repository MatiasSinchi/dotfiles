-- Menú de <espacio> (which-key): más corto y ordenado.
--  * Los atajos "hidden" siguen funcionando, solo no salen en el menú.
--  * Orden de los grupos: buscar → buffer/ventanas/tabs juntos → código → git → resto.
local group_order = {
  f = 1, -- file/find
  s = 2, -- search
  b = 3, -- buffer
  w = 4, -- windows
  ["<Tab>"] = 5, -- tabs
  c = 6, -- code
  x = 7, -- diagnostics/quickfix
  g = 8, -- git
  h = 9, -- historial
  a = 10, -- Copilot
  S = 11, -- scratch notas
  u = 12, -- ui
  q = 13, -- quit/session
  d = 14, -- debug
}

-- Solo en el primer nivel de <espacio>: atajos sueltos primero, luego los grupos en ese orden
local function leader_order(item)
  local path = item.node and item.node.path or {}
  local first = path[1]
  if #path == 2 and (first == "<Space>" or first == " ") and item.group then
    return group_order[item.key] or 100
  end
  return 0
end

return {
  "folke/which-key.nvim",
  opts = function(_, opts)
    opts.sort = { "local", leader_order, "group", "alphanum", "mod" }
    vim.list_extend(opts.spec, {
      {
        mode = { "n", "x" },
        -- <leader>a ("+ai") ya lo declara el extra ai.copilot-chat
        { "<leader>S", group = "scratch | notas" },
      },
      -- ocultos del menú (siguen funcionando)
      { "<leader>1", hidden = true },
      { "<leader>2", hidden = true },
      { "<leader>3", hidden = true },
      { "<leader>4", hidden = true },
      { "<leader>5", hidden = true },
      { "<leader>-", hidden = true }, -- dividir abajo
      { "<leader>|", hidden = true }, -- dividir a la derecha
      { "<leader>l", hidden = true }, -- :Lazy
      { "<leader>L", hidden = true }, -- changelog de LazyVim
      { "<leader>`", hidden = true }, -- buffer anterior (<espacio>bb hace lo mismo)
      { "<leader><space>", hidden = true }, -- buscar archivos
      { "<leader>.", hidden = true }, -- nota rápida (ahora en <espacio>S.)
    })
  end,
}
