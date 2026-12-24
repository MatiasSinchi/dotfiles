return {
  "folke/snacks.nvim",
  opts = {
    dashboard = {
      preset = {
        -- Esto usa la configuración predefinida de "keys" para que no tengas que escribirlas todas
        keys = {
          { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
          { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
          { icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
          { icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
          {
            icon = " ",
            key = "c",
            desc = "Config",
            action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
          },
          { icon = " ", key = "s", desc = "Restore Session", section = "session" },
          { icon = "󰒲 ", key = "L", desc = "Lazy", action = ":Lazy", enabled = package.loaded.lazy ~= nil },
          { icon = " ", key = "q", desc = "Quit", action = ":qa" },
        },
        header = [[
                                                                              
▄▄▄      ▄▄▄                   ▄        ▄▄▄▄  ▄▄▄▄ ▄▄▄▄▄ ▄▄▄      ▄▄▄ 
████▄  ▄████        ██         ▀        ▀███  ███▀  ███  ████▄  ▄████ 
███▀████▀███  ▀▀█▄ ▀██▀▀ ██ ██  ▄█▀▀▀    ███  ███   ███  ███▀████▀███ 
███  ▀▀  ███ ▄█▀██  ██   ██▄██  ▀███▄    ███▄▄███   ███  ███  ▀▀  ███ 
███      ███ ▀█▄██  ██    ▀██▀  ▄▄▄█▀     ▀████▀   ▄███▄ ███      ███ 
                           ██                                         
                         ▀▀▀                                          
        ]],

      },
      sections = {
        { section = "header" },
        { title = "Keymaps", section = "keys", indent = 2, padding = 1 },
        { title = "Recent Files", section = "recent_files", indent = 2, padding = 1 },
        { title = "Projects", section = "projects", indent = 2, padding = 1 },
        { section = "startup" },
      },
    },
  },
}
