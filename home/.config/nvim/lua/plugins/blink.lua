return {
  "saghen/blink.cmp",
  opts = {
    keymap = {
      -- Tab acepta la sugerencia (menú, snippet o ghost text de Copilot), como en VS Code
      preset = "super-tab",
      -- Libera Ctrl+K en insert: Caps+K sale de insert y sube (ver config/keymaps.lua)
      ["<C-k>"] = false,
    },
  },
}
