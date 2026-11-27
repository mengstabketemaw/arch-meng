local mainMod = "SUPER"
local SCRIPTS = "~/.config/hypr/scripts"

local function key(mods, k)
    if mods == "" then return k end
    return mods .. " + " .. k
end
local M = mainMod

-- Applications
hl.bind(key(M, "RETURN"),       hl.dsp.exec_cmd("kitty"))
hl.bind(key(M, "B"),            hl.dsp.exec_cmd("chromium"))
hl.bind(key(M, "E"),            hl.dsp.exec_cmd("nautilus --new-window"))
hl.bind(key(M .. " + CTRL", "E"), hl.dsp.exec_cmd("flatpak run com.tomjwatson.Emote"))
hl.bind(key(M, "SPACE"),        hl.dsp.exec_cmd("rofi -show drun"))
hl.bind(key(M, "N"),            hl.dsp.exec_cmd("~/.config/cheatsheet/cheatsheet"))
hl.bind(key(M, "Y"),            hl.dsp.exec_cmd(SCRIPTS .. "/wifi-menu.sh"))
hl.bind(key(M, "P"),            hl.dsp.exec_cmd(SCRIPTS .. "/vpn-toggle.sh"))
hl.bind(key(M, "ESCAPE"),       hl.dsp.exec_cmd(SCRIPTS .. "/scratch.sh"))
hl.bind(key(M, "bracketleft"),  hl.dsp.exec_cmd(SCRIPTS .. "/visualizer.sh cava"))
hl.bind(key(M, "bracketright"), hl.dsp.exec_cmd(SCRIPTS .. "/visualizer.sh dancer"))

-- Display zoom (done in Lua now; `hyprctl keyword` is gone in 0.57)
local function set_zoom(z)
    hl.config({ cursor = { zoom_factor = math.max(1, z) } })
end
local function zoom_by(delta)
    return function()
        set_zoom((tonumber(hl.get_config("cursor.zoom_factor")) or 1) + delta)
    end
end
hl.bind(key(M .. " + SHIFT", "mouse_down"), zoom_by(0.5))
hl.bind(key(M .. " + SHIFT", "mouse_up"),   zoom_by(-0.5))
hl.bind(key(M .. " + SHIFT", "Z"),          function() set_zoom(1) end)

-- Window management
hl.bind(key(M, "W"), hl.dsp.window.close())                                   -- killactive
hl.bind(key(M, "F"), hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" })) -- fullscreen 1
hl.bind(key(M, "M"), hl.dsp.exec_cmd("spotify-launcher"))
hl.bind(key(M, "T"), hl.dsp.exec_cmd("Telegram"))
hl.bind(key(M, "U"), hl.dsp.layout("togglesplit"))
hl.bind(key(M, "I"), hl.dsp.layout("swapsplit"))

-- Focus / swap / resize with vim keys
local dirs = { H = "left", L = "right", K = "up", J = "down" }
for k, dir in pairs(dirs) do
    hl.bind(key(M, k),            hl.dsp.focus({ direction = dir }))
    hl.bind(key(M .. " + ALT", k), hl.dsp.window.swap({ direction = dir }))
end
hl.bind(key(M .. " + SHIFT", "L"), hl.dsp.window.resize({ x = 100,  y = 0,    relative = true }))
hl.bind(key(M .. " + SHIFT", "H"), hl.dsp.window.resize({ x = -100, y = 0,    relative = true }))
hl.bind(key(M .. " + SHIFT", "J"), hl.dsp.window.resize({ x = 0,    y = 100,  relative = true }))
hl.bind(key(M .. " + SHIFT", "K"), hl.dsp.window.resize({ x = 0,    y = -100, relative = true }))

-- Mouse
hl.bind(key(M, "mouse:272"), hl.dsp.window.drag(),   { mouse = true })
hl.bind(key(M, "mouse:273"), hl.dsp.window.resize(), { mouse = true })
hl.bind(key(M, "G"), hl.dsp.group.toggle())

-- ALT+Tab: cycle and raise (was two binde lines on the same key)
hl.bind("ALT + Tab", function()
    hl.dispatch(hl.dsp.window.cycle_next())
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end, { repeating = true })

-- Actions
hl.bind(key(M .. " + CTRL", "R"),  hl.dsp.exec_cmd("hyprctl reload"))
hl.bind(key(M, "PRINT"),          hl.dsp.exec_cmd(SCRIPTS .. "/screenshot.sh"))
hl.bind(key(M .. " + ALT", "F"),   hl.dsp.exec_cmd(SCRIPTS .. "/screenshot.sh --instant"))
hl.bind(key(M .. " + ALT", "S"),   hl.dsp.exec_cmd(SCRIPTS .. "/screenshot.sh --instant-area"))
hl.bind(key(M, "DELETE"),         hl.dsp.exec_cmd(SCRIPTS .. "/text-extractor.sh"))
hl.bind(key(M .. " + CTRL", "P"),  hl.dsp.exec_cmd("qs ipc call power toggle"))
hl.bind(key(M, "V"),              hl.dsp.exec_cmd(SCRIPTS .. "/cliphist.sh"))
hl.bind(key(M .. " + CTRL", "L"),  hl.dsp.exec_cmd("pidof hyprlock || hyprlock"))
hl.bind(key(M, "period"),         hl.dsp.exec_cmd("rofimoji --selector rofi --files all --action copy"))

-- Waybar
hl.bind(key(M .. " + SHIFT", "B"), hl.dsp.exec_cmd("~/.config/waybar/launch.sh"))

-- Quickshell widgets
hl.bind(key(M .. " + CTRL", "S"), hl.dsp.exec_cmd("qs ipc call sidebar toggle"))
-- NOTE: SUPER+CTRL+C was bound twice in the old config (calculator AND calendar),
-- so both fired. Kept as-is; drop one line if that wasn't intended.
hl.bind(key(M .. " + CTRL", "C"), function()
    hl.dispatch(hl.dsp.exec_cmd("flatpak run org.gnome.Calculator"))
    hl.dispatch(hl.dsp.exec_cmd("qs ipc call calendar toggle"))
end)

-- Wallpaper
hl.bind(key(M .. " + SHIFT", "W"), hl.dsp.exec_cmd(SCRIPTS .. "/wallpaper-app.sh --random"))
hl.bind(key(M .. " + CTRL", "W"),  hl.dsp.exec_cmd(SCRIPTS .. "/wallpaper-app.sh"))
hl.bind(key(M .. " + ALT", "W"),   hl.dsp.exec_cmd(SCRIPTS .. "/wallpaper-automation.sh"))

-- Workspaces 1-10 (key 0 = workspace 10)
for i = 1, 10 do
    local k = tostring(i % 10)
    hl.bind(key(M, k),             hl.dsp.focus({ workspace = i }))
    hl.bind(key(M .. " + SHIFT", k), hl.dsp.window.move({ workspace = i }))
end

hl.bind(key(M, "mouse_down"), hl.dsp.focus({ workspace = "e+1" }))
hl.bind(key(M, "mouse_up"),   hl.dsp.focus({ workspace = "e-1" }))

-- "workspace empty": jump to the first workspace with no windows
hl.bind(key(M .. " + CTRL", "down"), function()
    for i = 1, 100 do
        local ws = hl.get_workspace(i)
        if ws == nil or ws.windows == 0 then
            hl.dispatch(hl.dsp.focus({ workspace = i }))
            return
        end
    end
end)

-- Special workspace
hl.bind(key(M .. " + SHIFT", "S"), hl.dsp.workspace.toggle_special())

-- Multimedia keys
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -q s +10%"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -q s 10%-"))
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { repeating = true, locked = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { repeating = true, locked = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("pactl set-sink-mute @DEFAULT_SINK@ toggle ; playerctl play-pause"))
hl.bind("XF86AudioPlay",         hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioPause",        hl.dsp.exec_cmd("playerctl pause"))
hl.bind("XF86AudioNext",         hl.dsp.exec_cmd("playerctl next"))
hl.bind("XF86AudioPrev",         hl.dsp.exec_cmd("playerctl previous"))
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("pactl set-source-mute @DEFAULT_SOURCE@ toggle"))
hl.bind("XF86Calculator",        hl.dsp.exec_cmd("flatpak run org.gnome.Calculator"))
hl.bind("XF86ScreenSaver",       hl.dsp.exec_cmd("pidof hyprlock || hyprlock")) -- lock key (old "XF86Lock" isn't a real keysym)

-- Keyboard backlight
hl.bind("code:238", hl.dsp.exec_cmd("brightnessctl -d smc::kbd_backlight s +10"))
hl.bind("code:237", hl.dsp.exec_cmd("brightnessctl -d smc::kbd_backlight s 10-"))
