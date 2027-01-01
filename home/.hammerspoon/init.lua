local function moverPorBundleID(bundleID, frame)
    for _, win in ipairs(hs.window.allWindows()) do
        local app = win:application()
        if app and app:bundleID() == bundleID then
            win:setFrame(frame)
            return true
        end
    end
    return false
end

local function moverVentana(appName, frame)
    local app = hs.application.find(appName)
    if app then
        local win = app:mainWindow()
        if win then
            win:setFrame(frame)
            return true
        end
    end
    return false
end

--[[
    LAYOUT: ⌃⌥⌘⇧+Return
    hs.hotkey.bind({"ctrl", "alt", "cmd", "shift"}, "return", function()
    local mainScreen = hs.screen.mainScreen()
    local screenFrame = mainScreen:frame()

    -- Definir todas las posiciones posibles
    local mitadIzquierda      = hs.geometry.rect(screenFrame.x, screenFrame.y, screenFrame.w / 2, screenFrame.h)
    local mitadDerecha        = hs.geometry.rect(screenFrame.x + screenFrame.w / 2, screenFrame.y, screenFrame.w / 2, screenFrame.h)
    local mitadSuperior       = hs.geometry.rect(screenFrame.x, screenFrame.y, screenFrame.w, screenFrame.h / 2)
    local mitadInferior       = hs.geometry.rect(screenFrame.x, screenFrame.y + screenFrame.h / 2, screenFrame.w, screenFrame.h / 2)
    local mitadSuperiorIzq    = hs.geometry.rect(screenFrame.x, screenFrame.y, screenFrame.w / 2, screenFrame.h / 2)
    local mitadSuperiorDer    = hs.geometry.rect(screenFrame.x + screenFrame.w / 2, screenFrame.y, screenFrame.w / 2, screenFrame.h / 2)
    local mitadInferiorIzq    = hs.geometry.rect(screenFrame.x, screenFrame.y + screenFrame.h / 2, screenFrame.w / 2, screenFrame.h / 2)
    local mitadInferiorDer    = hs.geometry.rect(screenFrame.x + screenFrame.w / 2, screenFrame.y + screenFrame.h / 2, screenFrame.w / 2, screenFrame.h / 2)

    -- Abrir apps
    hs.execute('open "/Users/matiassinchi/Applications/GitHub.app"')
    hs.application.launchOrFocus("Visual Studio Code")
    hs.application.launchOrFocus("Ghostty")

    hs.timer.doAfter(2, function()
        -- GitHub por bundle ID (Safari App)
        moverPorBundleID("com.apple.Safari.WebApp.259DA230-2777-47A5-9C09-3CF5A12C8C05", mitadSuperiorIzq)
        moverVentana("Visual Studio Code", mitadDerecha)
        moverVentana("Ghostty", mitadInferiorIzq)
    end)
end)
--]]


-- ⌥+Tab: desminimiza las ventanas de la app activa (incluye web apps de Safari/Chrome);
-- si no hay minimizadas, alterna entre sus ventanas abiertas.
function toggleVentanasApp()
    local app = hs.application.frontmostApplication()
    if not app then return end

    local minimizadas, abiertas = {}, {}
    for _, w in ipairs(app:allWindows()) do
        if w:isStandard() or w:isMinimized() then
            if w:isMinimized() then
                table.insert(minimizadas, w)
            else
                table.insert(abiertas, w)
            end
        end
    end

    if #minimizadas > 0 then
        for _, w in ipairs(minimizadas) do w:unminimize() end
        minimizadas[#minimizadas]:focus()
        return
    end

    if #abiertas > 1 then
        -- Ordenar por z-order (de adelante hacia atrás) y traer la de más atrás
        local orden = {}
        for i, w in ipairs(hs.window.orderedWindows()) do orden[w:id()] = i end
        table.sort(abiertas, function(a, b)
            return (orden[a:id()] or math.huge) < (orden[b:id()] or math.huge)
        end)
        abiertas[#abiertas]:focus()
    end
end

hs.hotkey.bind({"alt"}, "tab", toggleVentanasApp)

hs.hotkey.bind({"ctrl", "cmd"}, "r", function()
    hs.reload()
end)
require("hs.ipc")

hs.allowAppleScript(true)

-- Mouse follows focus: al cambiar de app/ventana con el teclado, si el cursor quedó
-- fuera de la ventana enfocada, lo movemos al centro de ésta. Así el scroll (rueda o
-- mouse_key de Karabiner) y el hover llegan a la ventana con foco y no a la anterior.
local ignorarMouseFollows = {
    ["com.raycast.macos"] = true,
}

local function cursorSigueFoco(win)
    if not win or not win:isStandard() then return end
    local app = win:application()
    if app and ignorarMouseFollows[app:bundleID() or ""] then return end
    if next(hs.mouse.getButtons()) then return end -- no interferir si se está arrastrando

    local frame = win:frame()
    local pos = hs.mouse.absolutePosition()
    if not hs.geometry.point(pos):inside(frame) then
        hs.mouse.absolutePosition(hs.geometry.rectMidPoint(frame))
    end
end

-- ✦Y (Right Cmd + Y): trae al frente la ventana de mpv (la de `ver` o la de `yt`).
-- mpv no es una app con bundle (no tiene .app), así que se busca por nombre.
function enfocarMpv()
    for _, app in ipairs(hs.application.runningApplications()) do
        if app:name() == "mpv" then
            local win = app:mainWindow() or app:allWindows()[1]
            if win then
                if win:isMinimized() then win:unminimize() end
                app:activate()
                win:focus()
                return
            end
        end
    end
    hs.alert.show("mpv no está abierto", 1)
end

hs.hotkey.bind({"cmd", "ctrl", "alt", "shift"}, "y", enfocarMpv)

mouseFollowsFocusFilter = hs.window.filter.new()
mouseFollowsFocusFilter:subscribe(hs.window.filter.windowFocused, function(win)
    -- pequeño retraso para que la ventana termine de ponerse en primer plano
    hs.timer.doAfter(0.05, function()
        cursorSigueFoco(hs.window.focusedWindow() or win)
    end)
end)

-- ✦B (Hyper + B): abre btop en Rex (reemplaza Activity Monitor).
-- ~/.config/rex/btop.sh crea (o reutiliza) la sesión "btop" y la trae al frente.
hs.hotkey.bind({"cmd", "ctrl", "alt", "shift"}, "b", function()
    hs.task.new(os.getenv("HOME") .. "/.config/rex/btop.sh", nil):start()
end)

-- ✦F (Hyper + F): abre yazi en Rex (antes lo usaba Raycast).
-- ~/.config/rex/yazi.sh crea (o reutiliza) la sesión "yazi" y la trae al frente.
hs.hotkey.bind({"cmd", "ctrl", "alt", "shift"}, "f", function()
    hs.task.new(os.getenv("HOME") .. "/.config/rex/yazi.sh", nil):start()
end)

-- ✦V (Hyper + V): abre nvim en Rex, ejecutando `nvim .` desde la carpeta personal.
-- ~/.config/rex/nvim.sh crea (o reutiliza) la sesión "nvim" y la trae al frente.
hs.hotkey.bind({"cmd", "ctrl", "alt", "shift"}, "v", function()
    hs.task.new(os.getenv("HOME") .. "/.config/rex/nvim.sh", nil):start()
end)

-- Page Up / Page Down = scroll continuo mientras se mantiene la tecla.
-- Manda píxeles (como un trackpad) y no clics de rueda, así que macOS no le aplica
-- aceleración: velocidad constante, con arranque y frenado suaves.
-- El scroll va a la ventana con foco aunque el cursor esté sobre otra (pantalla dividida).
scrollPagina = {
    velocidad = 1100, -- píxeles por segundo al mantener la tecla
    arranque = 0.06,  -- segundos (aprox.) hasta tomar velocidad
    frenado = 0.10,   -- segundos (aprox.) de deslizamiento al soltar
    maximo = 20,      -- corta solo si nunca llega el aviso de tecla soltada
}

local sp = { v = 0, resto = 0, dir = 0 }

-- Con el cursor dentro de la ventana con foco se respeta (elige el panel); si no, su centro.
local function puntoDeScroll()
    local pos = hs.mouse.absolutePosition()
    local win = hs.window.focusedWindow()
    if not win then return pos end
    local f = win:frame()
    if hs.geometry.point(pos):inside(f) then return pos end
    return hs.geometry.rectMidPoint(f)
end

local function paso()
    local ahora = hs.timer.absoluteTime() / 1e9
    local dt = math.min(ahora - sp.t, 0.05)
    sp.t = ahora
    if sp.dir ~= 0 and ahora - sp.inicio > scrollPagina.maximo then sp.dir = 0 end

    local meta = sp.dir * scrollPagina.velocidad
    local tau = (sp.dir ~= 0 and scrollPagina.arranque or scrollPagina.frenado)
    sp.v = meta + (sp.v - meta) * math.exp(-dt / tau)

    sp.resto = sp.resto + sp.v * dt
    local px = sp.resto >= 0 and math.floor(sp.resto) or math.ceil(sp.resto)
    if px ~= 0 then
        sp.resto = sp.resto - px
        local ev = hs.eventtap.event.newScrollEvent({ 0, px }, {}, "pixel")
        ev:location(sp.punto)
        ev:post()
    end
    if sp.dir == 0 and math.abs(sp.v) < 15 then
        sp.timer:stop()
        sp.v, sp.resto = 0, 0
    end
end
sp.timer = hs.timer.new(1 / 120, paso)

function scrollPagina.empezar(dir) -- 1 = arriba, -1 = abajo
    sp.dir = dir
    sp.punto = puntoDeScroll()
    sp.inicio = hs.timer.absoluteTime() / 1e9
    if not sp.timer:running() then
        sp.t = sp.inicio
        sp.timer:start()
    end
end
function scrollPagina.soltar(dir)
    if sp.dir == dir then sp.dir = 0 end
end

for tecla, dir in pairs({ pageup = 1, pagedown = -1 }) do
    hs.hotkey.bind({}, tecla,
        function() scrollPagina.empezar(dir) end,
        function() scrollPagina.soltar(dir) end)
end

-- Pantalla integrada: más grande cuando hay monitor externo conectado
local NOMBRE_INTEGRADA = "Built-in Retina Display"
local MODO_SOLO    = { w = 1440, h = 900 }
local MODO_EXTERNO = { w = 1280, h = 800 }

local function ajustarPantallaIntegrada()
    local integrada -- comparación literal: hs.screen.find usa patrones Lua y el "-" rompe el match
    for _, s in ipairs(hs.screen.allScreens()) do
        if s:name() == NOMBRE_INTEGRADA then integrada = s end
    end
    if not integrada then return end -- modo clamshell: no está activa
    local m = (#hs.screen.allScreens() > 1) and MODO_EXTERNO or MODO_SOLO
    local actual = integrada:currentMode()
    if actual.w ~= m.w or actual.h ~= m.h then -- evita bucle con el watcher
        integrada:setMode(m.w, m.h, 2, 60, 8)
    end
end

pantallaWatcher = hs.screen.watcher.new(ajustarPantallaIntegrada):start() -- global: evita el GC
ajustarPantallaIntegrada()
