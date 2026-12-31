-- Exclusiones compartidas para el buscador de archivos (<leader><space>, <leader>ff)
-- y la búsqueda del explorador de snacks. La lista vive en ~/.config/fzf/excludes.txt
-- y es la misma que usa fzf (~/.config/fzf/files.sh): edítala allí, no aquí.
local M = {}

local file = vim.fs.joinpath(vim.uv.os_homedir(), ".config", "fzf", "excludes.txt")

--- Lee excludes.txt: secciones [always] y [home], una exclusión por línea.
---@return table<string, string[]>
local function load()
  local sections = { always = {}, home = {} }
  local ok, lines = pcall(vim.fn.readfile, file)
  if not ok then
    vim.notify("excludes: no se pudo leer " .. file, vim.log.levels.WARN)
    return sections
  end
  local cur
  for _, line in ipairs(lines) do
    local name = line:match("^%[(.-)%]$")
    if name then
      cur = name
    elseif cur and not line:match("^%s*#") and not line:match("^%s*$") then
      sections[cur] = sections[cur] or {}
      table.insert(sections[cur], line)
    end
  end
  return sections
end

M.sections = load()
M.always = M.sections.always
M.only_home = M.sections.home

--- Devuelve la lista de exclusiones para una búsqueda que empieza en `cwd`.
---@param cwd? string
---@return string[]
function M.for_cwd(cwd)
  local home = vim.fs.normalize(vim.uv.os_homedir())
  local list = vim.deepcopy(M.always)
  if vim.fs.normalize(cwd or vim.uv.cwd() or "") == home then
    vim.list_extend(list, M.only_home)
  end
  return list
end

return M
