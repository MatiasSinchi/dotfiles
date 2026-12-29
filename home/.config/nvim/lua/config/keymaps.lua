-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- x y X borran el carácter sin guardarlo en el portapapeles ni en los registros
-- (d, c y y siguen copiando como siempre)
vim.keymap.set("n", "x", '"_x', { desc = "Delete char (no yank)" })
vim.keymap.set("n", "X", '"_X', { desc = "Delete char before (no yank)" })

-- Carpeta del archivo abierto (o la de trabajo, si el buffer no es un archivo)
local function file_dir()
  local dir = vim.fn.expand("%:p:h")
  if vim.bo.buftype ~= "" or vim.fn.isdirectory(dir) == 0 then
    dir = vim.fn.getcwd()
  end
  return dir
end

-- <espacio>fd: terminal en la carpeta del archivo abierto
vim.keymap.set("n", "<leader>fd", function()
  Snacks.terminal(nil, { cwd = file_dir() })
end, { desc = "Terminal (carpeta del archivo)" })

-- Ctrl+/: igual, en la carpeta del archivo; dentro de la terminal, la oculta
-- (<C-_> es lo que envían algunas terminales al pulsar Ctrl+/)
for _, lhs in ipairs({ "<C-/>", "<C-_>" }) do
  vim.keymap.set({ "n", "t" }, lhs, function()
    if vim.bo.buftype == "terminal" then
      vim.cmd("close")
    else
      Snacks.terminal.focus(nil, { cwd = file_dir() })
    end
  end, { desc = "Terminal (carpeta del archivo)" })
end

-- <espacio>gr: ejecutar el programa Go de la carpeta del archivo (q cierra)
vim.keymap.set("n", "<leader>gr", function()
  local cmd = { "go", "run", "." }
  local opts = { cwd = file_dir(), interactive = false }
  -- cerrar la ejecución anterior para que vuelva a correr en vez de mostrarla
  local old = Snacks.terminal.get(cmd, vim.tbl_extend("force", opts, { create = false }))
  if old then
    old:close()
  end
  Snacks.terminal.get(cmd, opts)
end, { desc = "Go run" })

-- U rehace (como Ctrl+R), en vez de deshacer todos los cambios de la línea
vim.keymap.set("n", "U", "<C-r>", { desc = "Redo" })

-- <espacio>h: grupo "historial" (los atajos originales de LazyVim siguen activos)
vim.keymap.set("n", "<leader>hh", function()
  Snacks.picker.undo()
end, { desc = "Cambios del archivo (undo)" })
vim.keymap.set("n", "<leader>hf", function()
  Snacks.picker.git_log_file()
end, { desc = "Commits del archivo" })
vim.keymap.set("n", "<leader>hl", function()
  Snacks.picker.git_log({ cwd = LazyVim.root.git() })
end, { desc = "Log del repositorio" })
vim.keymap.set("n", "<leader>hb", function()
  Snacks.picker.git_log_line()
end, { desc = "Historial de la línea" })

-- nombre del grupo en which-key
local ok, wk = pcall(require, "which-key")
if ok then
  wk.add({ { "<leader>h", group = "historial" } })
end

-- Caps es Esc (tocada) y Ctrl (con otra tecla), así que Caps + h/j/k/l/o llega siempre
-- como Ctrl. Qué significa lo decide el modo, no la velocidad:
--   normal: Ctrl de verdad (cambiar de ventana; Ctrl+O vuelve atrás)
--   resto:  Esc y la letra (salir de insert/visual y moverse, u abrir línea con o)
for _, key in ipairs({ "h", "j", "k", "l", "o" }) do
  local lhs = "<C-" .. key .. ">"
  vim.keymap.set({ "i", "v", "o" }, lhs, "<Esc>" .. key, { remap = true, desc = "Esc y " .. key })
  -- en la línea de comandos, <Esc> dentro de un mapeo ejecutaría el comando; <C-c> lo cancela
  vim.keymap.set("c", lhs, "<C-c>" .. key, { remap = true, desc = "Cancelar y " .. key })
end
