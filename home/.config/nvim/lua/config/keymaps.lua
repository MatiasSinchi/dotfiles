-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- x y X borran el carácter sin guardarlo en el portapapeles ni en los registros
-- (d, c y y siguen copiando como siempre)
vim.keymap.set("n", "x", '"_x', { desc = "Delete char (no yank)" })
vim.keymap.set("n", "X", '"_X', { desc = "Delete char before (no yank)" })

-- Split horizontal con <espacio>_ (antes <espacio>-, que se confundía con el dash)
pcall(vim.keymap.del, "n", "<leader>-")
vim.keymap.set("n", "<leader>_", "<C-W>s", { desc = "Split Window Below", remap = true })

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

-- <espacio>fy / <espacio>fY: copiar la ruta del archivo abierto al portapapeles
-- (LazyVim usa clipboard=unnamedplus, así que se puede pegar en cualquier app).
local function copy_path(relative)
  local name = vim.api.nvim_buf_get_name(0)
  if name == "" or vim.bo.buftype ~= "" then
    vim.notify("Este buffer no es un archivo", vim.log.levels.WARN)
    return
  end
  local path = relative and vim.fn.fnamemodify(name, ":.") or vim.fn.fnamemodify(name, ":p")
  vim.fn.setreg("+", path)
  vim.notify("Copiado: " .. path)
end
vim.keymap.set("n", "<leader>fy", function() copy_path(false) end, { desc = "Copiar ruta del archivo" })
vim.keymap.set("n", "<leader>fY", function() copy_path(true) end, { desc = "Copiar ruta relativa" })

-- Ventanas: Option+h/j/k/l mueven el borde de la ventana actual hacia esa dirección
-- (normal y terminal): <A-j> crece hacia abajo, <A-k> hacia arriba, <A-h> hacia la
-- izquierda, <A-l> hacia la derecha. Si en ese lado no hay otra ventana (estás en el
-- borde de la pantalla), la ventana se encoge desde el lado contrario.
-- Option+= las iguala todas (también sirve <espacio>w=, que es Ctrl+w =).
-- Karabiner deja pasar Option+HJKL tal cual cuando nvim está activo (ver autocmds.lua).
-- En normal, <A-j>/<A-k> ya no mueven la línea (en insert y visual siguen igual).
local step = 4

-- Ventana vecina en esa dirección (h/j/k/l), o nil si no hay
local function neighbor(dir)
  local nr = vim.fn.winnr()
  local other = vim.fn.winnr(dir)
  if other == nr then
    return nil
  end
  return vim.fn.win_getid(other)
end

-- Paneles de edgy: se redimensionan con su API (con :resize edgy lo revierte).
-- Crecen si pulsas hacia donde se abre el panel (el de abajo con <A-k>, etc.).
local edgy_grow = { bottom = "k", top = "j", right = "h", left = "l" }
local edgy_shrink = { bottom = "j", top = "k", right = "l", left = "h" }
local function resize_edgy(dir)
  local ok, editor = pcall(require, "edgy.editor")
  local ew = ok and editor.get_win() or nil
  if not ew then
    return false
  end
  local pos = ew.view.edgebar.pos
  local dim = (pos == "left" or pos == "right") and "width" or "height"
  if edgy_grow[pos] == dir then
    ew:resize(dim, step)
  elseif edgy_shrink[pos] == dir then
    ew:resize(dim, -step)
  end
  return true
end

local function move_border(dir)
  return function()
    if resize_edgy(dir) then
      return
    end
    local cur = vim.api.nvim_get_current_win()
    if vim.api.nvim_win_get_config(cur).relative ~= "" then
      return -- ventana flotante
    end
    -- j/k mueven bordes horizontales; h/l, verticales
    local move = (dir == "j" or dir == "k") and vim.fn.win_move_statusline or vim.fn.win_move_separator
    local forward = (dir == "j" or dir == "l") -- hacia abajo / derecha
    local ahead = neighbor(dir)
    local behind = neighbor(({ j = "k", k = "j", h = "l", l = "h" })[dir])
    if ahead and forward then
      move(cur, step) -- mi borde de abajo/derecha avanza: crezco hacia allá
    elseif ahead then
      move(ahead, -step) -- el borde de arriba/izquierda retrocede: crezco hacia allá
    elseif behind and forward then
      move(behind, step) -- sin vecina delante: mi borde de arriba/izquierda avanza (me encojo)
    elseif behind then
      move(cur, -step) -- mi borde de abajo/derecha retrocede (me encojo)
    end
  end
end

for _, mode in ipairs({ "n", "t" }) do
  vim.keymap.set(mode, "<A-h>", move_border("h"), { desc = "Ventana crece a la izquierda" })
  vim.keymap.set(mode, "<A-j>", move_border("j"), { desc = "Ventana crece hacia abajo" })
  vim.keymap.set(mode, "<A-k>", move_border("k"), { desc = "Ventana crece hacia arriba" })
  vim.keymap.set(mode, "<A-l>", move_border("l"), { desc = "Ventana crece a la derecha" })
  vim.keymap.set(mode, "<A-=>", "<cmd>wincmd =<cr>", { desc = "Igualar ventanas" })
end

-- <espacio>1 … <espacio>5: saltar a la tab (tabpage) con ese número
-- (si esa tab no existe, no hace nada)
for i = 1, 5 do
  vim.keymap.set("n", "<leader>" .. i, function()
    if i <= vim.fn.tabpagenr("$") then
      vim.cmd("tabnext " .. i)
    end
  end, { desc = "Ir a tab " .. i })
end
