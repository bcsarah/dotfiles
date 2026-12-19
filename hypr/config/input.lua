--- INPUT ---
hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "alt-intl",
        repeat_delay = 200,
        repeat_rate = 30,

        follow_mouse = 1,
        sensitivity = 0,

        touchpad = {
            natural_scroll = true,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})
