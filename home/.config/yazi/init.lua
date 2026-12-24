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
