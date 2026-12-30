-- Columnas de fecha en formato dd/mm (en vez del mm/dd por defecto de yazi).
local function fmt(time)
  time = math.floor(time or 0)
  if time == 0 then
    return ""
  elseif os.date("%Y", time) == os.date("%Y") then
    return os.date("%d/%m %H:%M", time) -- este año: 22/12 17:55
  else
    return os.date("%d/%m  %Y", time)   -- otros años: 22/12  2025
  end
end

function Linemode:fecha() return fmt(self._file.cha.mtime) end     -- modificación
function Linemode:creacion() return fmt(self._file.cha.btime) end  -- creación

-- ----------------------------------------------------------------------------
-- Barra de atajos (como el --header de fzf): una línea fija con las teclas.
-- Cambia sola según el contexto: normal · archivos marcados · algo copiado/cortado.
-- Es texto fijo: si cambias una tecla en keymap.toml, cámbiala también aquí.
-- Si la ventana es angosta se ocultan las últimas; "~ ayuda" se ve siempre.
-- ----------------------------------------------------------------------------
local BARRA = "abajo" -- "abajo" o "arriba"

-- { tecla, texto, menu = true si la tecla abre un submenú }
local ATAJOS = {
  normal = {
    { "g", "ir a", menu = true },
    { "c", "portapapeles", menu = true },
    { ",", "ordenar", menu = true },
    { "t", "pestaña", menu = true },
    { "m", "columna", menu = true },
    { "f", "fzf" },
    { "F", "filtrar" },
    { "spc", "marcar" },
    { "y", "copiar" },
    { "x", "cortar" },
    { "a", "crear" },
    { "r", "renombrar" },
    { "d", "papelera" },
    { ".", "ocultos" },
    { "Q", "salir aquí" },
  },
  marcados = {
    { "y", "copiar" },
    { "x", "cortar" },
    { "d", "papelera" },
    { "r", "renombrar" },
    { "o", "abrir" },
    { "c", "portapapeles", menu = true },
    { "^a", "todos" },
    { "^r", "invertir" },
    { "esc", "desmarcar" },
  },
  pegar = {
    { "p", "pegar aquí" },
    { "P", "pegar y reemplazar" },
    { "Y", "cancelar" },
    { "g", "ir a", menu = true },
    { "f", "fzf" },
    { "-", "symlink" },
  },
}
local AYUDA = { "~", "ayuda" }

-- Catppuccin Macchiato, igual que fzf
local C = { menu = "#c6a0f6", tecla = "#ed8796", texto = "#a5adcb", sep = "#6e738d" }

local function atajo(a)
  return ui.Line {
    ui.Span(a[1]):fg(a.menu and C.menu or C.tecla):bold(),
    ui.Span(" " .. a[2]):fg(C.texto),
  }
end

Atajos = { _id = "atajos" }

function Atajos:new(area, tab)
  return setmetatable({ _area = area, _tab = tab }, { __index = self })
end

function Atajos:reflow() return { self } end

function Atajos:redraw()
  local lista = ATAJOS.normal
  if #self._tab.selected > 0 then
    lista = ATAJOS.marcados
  elseif #cx.yanked > 0 then
    lista = ATAJOS.pegar
  end

  local ayuda = atajo(AYUDA)
  local libre = self._area.w - ayuda:width() - 3 -- márgenes + separación
  local spans, usado = { " " }, 0
  for i, a in ipairs(lista) do
    local item = atajo(a)
    local ancho = item:width() + (i > 1 and 3 or 0)
    if usado + ancho > libre then
      break
    end
    if i > 1 then
      spans[#spans + 1] = ui.Span(" · "):fg(C.sep)
    end
    spans[#spans + 1] = item
    usado = usado + ancho
  end

  return {
    ui.Line(spans):area(self._area),
    ui.Line({ ayuda, " " }):area(self._area):align(ui.Align.RIGHT),
  }
end

-- Reservar una fila para la barra y dejar el resto a yazi.
local root_layout, root_build = Root.layout, Root.build

function Root:layout()
  local arriba = BARRA == "arriba"
  local filas = ui.Layout()
    :direction(ui.Layout.VERTICAL)
    :constraints(arriba and { ui.Constraint.Length(1), ui.Constraint.Fill(1) }
      or { ui.Constraint.Fill(1), ui.Constraint.Length(1) })
    :split(self._area)

  local total = self._area
  self._area = filas[arriba and 2 or 1]
  root_layout(self)
  self._area = total
  self._fila_atajos = filas[arriba and 1 or 2]
end

function Root:build()
  root_build(self)
  -- Antes del último hijo (Modal), para que los menús queden por encima.
  table.insert(self._children, #self._children, Atajos:new(self._fila_atajos, cx.active))
end
