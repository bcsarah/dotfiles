--- BINDS ---
local function layout_bind(bind_table)
    return function()
        local workspace = hl.get_active_special_workspace() or hl.get_active_workspace()
        if not workspace then return end

        local layout = workspace.tiled_layout

        if bind_table[layout] then
            hl.dispatch(bind_table[layout])
        end
    end
end

local mainMod = "SUPER"

-- Homerow
hl.bind(mainMod .. " + Return",   hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + Q",        hl.dsp.window.close())
hl.bind(mainMod .. " + E",        hl.dsp.exec_cmd("kitty -e ranger"))
hl.bind(mainMod .. " + R",        hl.dsp.exec_cmd("rofi -show drun"))
hl.bind(mainMod .. "+ Shift + R", hl.dsp.exec_cmd("rofi -show run"))

-- Apps
hl.bind(mainMod .. " + B",      hl.dsp.exec_cmd("firefox"))
hl.bind(mainMod .. " + Period", hl.dsp.exec_cmd("rofi -show emoji"))
hl.bind(mainMod .. " + C",      hl.dsp.exec_cmd("rofi -show calc"))
hl.bind(mainMod .. " + Z",      hl.dsp.exec_cmd("pavucontrol"))

-- Scripts
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("~/dotfiles/scripts/power"))
hl.bind(mainMod .. " + N",      hl.dsp.exec_cmd("~/dotfiles/scripts/dev"))
hl.bind(mainMod .. " + O",      hl.dsp.exec_cmd("~/dotfiles/scripts/notes"))

-- Focus
hl.bind(mainMod .. " + h", layout_bind({
    scrolling = hl.dsp.layout("focus l"),
    dwindle = hl.dsp.focus({ direction = "left" })

}))

hl.bind(mainMod .. " + l", layout_bind({
    scrolling = hl.dsp.layout("focus r"),
    dwindle = hl.dsp.focus({ direction = "right" })
}))

hl.bind(mainMod .. " + j", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + k", hl.dsp.focus({ direction = "up" }))

-- Move
hl.bind(mainMod .. " + Shift + h", layout_bind({
    scrolling = hl.dsp.layout("swapcol l"),
    dwindle = hl.dsp.window.move({ direction = "left" }),
}))

hl.bind(mainMod .. " + Shift + l", layout_bind({
    scrolling = hl.dsp.layout("swapcol r"),
    dwindle = hl.dsp.window.move({ direction = "right" }),
}))

hl.bind(mainMod .. " + Shift + j", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + Shift + k", hl.dsp.window.move({ direction = "up" }))

-- Resize
hl.bind(mainMod .. " + Ctrl + H", hl.dsp.window.resize({ x = -50, y = 0, relative = true }))
hl.bind(mainMod .. " + Ctrl + J", hl.dsp.window.resize({ x = 0, y = 50, relative = true }))
hl.bind(mainMod .. " + Ctrl + K", hl.dsp.window.resize({ x = 0, y = -50, relative = true }))
hl.bind(mainMod .. " + Ctrl + L", hl.dsp.window.resize({ x = 50, y = 0, relative = true }))

-- Layout
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mainMod .. " + U", hl.dsp.layout("togglesplit")) -- dwindle only

-- Printscreen
hl.bind(mainMod .. " + P",         hl.dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy'))
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd("grim -g - | wl-copy"))

-- Mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Workspaces
for i = 1, 4 do
    hl.bind(mainMod .. " + " .. i,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. i,     hl.dsp.window.move({ workspace = i }))
end

-- Multimedia
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })
