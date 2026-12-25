-- Orden del explorador de snacks: por modificación, por creación o por nombre.
-- snacks.explorer no trae opción de sort, así que se reemplaza Tree:walk.
-- Dentro del explorador, `gs` cambia entre modos.
local modes = { "mtime", "birthtime", "name" }
local labels = {
  mtime = "últimos modificados",
  birthtime = "últimos añadidos",
  name = "nombre",
}

return {
  "folke/snacks.nvim",
  opts = function(_, opts)
    local uv = vim.uv or vim.loop
    local Tree = require("snacks.explorer.tree")

    local state = { mode = "mtime" } -- modo por defecto

    -- caché corta para no hacer stat de cada nodo en cada redibujado
    local cache, cache_time = {}, 0
    local function stamp(path, field)
      local now = uv.now()
      if now - cache_time > 1000 then
        cache, cache_time = {}, now
      end
      local key = field .. path
      if cache[key] == nil then
        local st = uv.fs_lstat(path)
        local t = st and st[field]
        cache[key] = t and (t.sec + t.nsec / 1e9) or 0
      end
      return cache[key]
    end

    ---@param node snacks.picker.explorer.Node
    ---@param fn fun(node: snacks.picker.explorer.Node):boolean?
    ---@param wopts? {all?: boolean}
    function Tree:walk(node, fn, wopts)
      local abort = fn(node)
      if abort ~= nil then
        return abort
      end
      local children = vim.tbl_values(node.children)
      local mode = state.mode
      table.sort(children, function(a, b)
        if a.dir ~= b.dir then
          return a.dir
        end
        if mode ~= "name" then
          local ta, tb = stamp(a.path, mode), stamp(b.path, mode)
          if ta ~= tb then
            return ta > tb -- más reciente primero
          end
        end
        return a.name < b.name
      end)
      for c, child in ipairs(children) do
        child.last = c == #children
        if child.dir and (child.open or (wopts and wopts.all)) then
          abort = self:walk(child, fn, wopts)
        else
          abort = fn(child)
        end
        if abort then
          return true
        end
      end
      return false
    end

    opts.picker = vim.tbl_deep_extend("force", opts.picker or {}, {
      sources = {
        explorer = {
          actions = {
            explorer_cycle_sort = function(picker)
              local idx = vim.fn.index(modes, state.mode) + 1
              state.mode = modes[idx % #modes + 1]
              cache = {}
              Snacks.notify.info("Explorer ordenado por " .. labels[state.mode])
              picker.list:set_target()
              picker:find()
            end,
          },
          win = { list = { keys = { ["gs"] = "explorer_cycle_sort" } } },
        },
      },
    })
  end,
}
