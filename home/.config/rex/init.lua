-- Rex configuration.
-- Migrated from Ghostty and iTerm2: neither defines any key bindings,
-- so Rex's default key bindings are kept as they are.

-- Vim-style pane resize: ctrl+cmd + h/j/k/l
-- (el focus entre panes usa los defaults cmd+[ y cmd+])
rex.bind("ctrl+cmd+h", "pane.resize", { direction = "left" })
rex.bind("ctrl+cmd+j", "pane.resize", { direction = "down" })
rex.bind("ctrl+cmd+k", "pane.resize", { direction = "up" })
rex.bind("ctrl+cmd+l", "pane.resize", { direction = "right" })

-- Vim-style pane split (crea una terminal nueva): cmd+shift + h/j/k/l
rex.bind("cmd+shift+h", "pane.split", { direction = "left" })
rex.bind("cmd+shift+j", "pane.split", { direction = "down" })
rex.bind("cmd+shift+k", "pane.split", { direction = "up" })
rex.bind("cmd+shift+l", "pane.split", { direction = "right" })

-- Reabrir lo último que se cerró (panel, pestaña o sesión): cmd+shift+t
rex.bind("cmd+shift+t", "session.undo_close")

-- Go to Anything (buscar sesiones, pestañas y paneles): cmd+p
rex.bind("cmd+p", "pane.go_to")

-- Modo copia directo en visual: entra a copy mode y empieza la selección
rex.action{
  name  = "copy_visual",
  title = "Copy Mode: Visual (char)",
  run   = function(ctx, args)
    rex.client.queue("pane.copy_mode.enter")
    rex.client.queue("pane.copy_mode.select", { mode = "char" })
  end,
}
rex.action{
  name  = "copy_visual_line",
  title = "Copy Mode: Visual Line",
  run   = function(ctx, args)
    rex.client.queue("pane.copy_mode.enter")
    rex.client.queue("pane.copy_mode.select", { mode = "line" })
  end,
}
rex.bind("ctrl+cmd+v", "copy_visual")
rex.bind("ctrl+cmd+shift+v", "copy_visual_line")

-- Yazi bajo demanda: abre un panel a la derecha con yazi (cmd+shift+y),
-- en la carpeta del panel donde estabas. Al salir con q el panel se cierra solo.
rex.action{
  name  = "yazi_split",
  title = "Open Yazi in a split",
  run   = function(ctx, args)
    -- carpeta actual del panel enfocado (el server no la hereda solo).
    -- pwd devuelve una URL tipo file://host/ruta, con %xx escapado.
    local dir = os.getenv("HOME")
    if ctx.block_id then
      local ok, r = pcall(function() return rex.block(ctx.block_id):pwd({}) end)
      if ok and r and r.pwd then
        local path = r.pwd:gsub("^file://[^/]*", ""):gsub("%%(%x%x)", function(h)
          return string.char(tonumber(h, 16))
        end)
        if path ~= "" then dir = path end
      end
    end
    local argv = { "/opt/homebrew/bin/rex", "split", "--split=right", "--cwd", dir }
    if ctx.block_id then
      table.insert(argv, 2, "-b")
      table.insert(argv, 3, ctx.block_id)
    end
    table.insert(argv, "--")
    table.insert(argv, "yazi")
    rex.exec(argv)
  end,
}
rex.bind("cmd+shift+y", "yazi_split")

-- btop en su propia sesión "btop" (cmd+shift+b). Si ya existe, cambia a ella.
-- Hyper+A (Hammerspoon) llama directo a ~/.config/rex/btop.sh.
rex.action{
  name  = "btop_window",
  title = "Open btop",
  run   = function(ctx, args)
    rex.exec({ os.getenv("HOME") .. "/.config/rex/btop.sh" })
  end,
}
rex.bind("cmd+shift+b", "btop_window")
