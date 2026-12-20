--- WINDOW RULES ---

-- Ignore maximize requests from all apps. You'll probably like this.
hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

-- Fix some dragging issues with XWayland
hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

-- Kitty
hl.window_rule({
    name = "kitty-workspace",
    match = {
        class = "^kitty$",
    },
    workspace = "1",
    focus_on_activate = true,
})

-- Firefox
hl.window_rule({
    name = "firefox-workspace",
    match = {
        class = "^(firefox|Firefox)$",
    },
    workspace = "2",
})

hl.window_rule({
    name = "picture-in-picture",
    match = {
        title = "^(Picture-in-Picture)$",
    },
    float = true,
})

-- Games
local games = {
    "com.valvesoftware.Steam",
    "sh.ppy.osu",
    "org.vinegarhq.Sober",
    "com.fightcade.Fightcade",
    "net.clonehero.CloneHero",
}

for _, class in ipairs(games) do
    hl.window_rule({
        name = "game-" .. class,
        match = {
            class = "^" .. class .. "$",
        },
        workspace = "3",
    })
end

-- Pavucontrol
hl.window_rule({
    name = "pavucontrol",
    match = {
        class = "^org.pulseaudio.pavucontrol$",
    },
    float = true,
    center = true,
})

