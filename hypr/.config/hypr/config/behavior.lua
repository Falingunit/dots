-- Layout settings
hl.config({
    dwindle = {
        preserve_split = true,
    },
})

-- Desktop behavior

hl.config({
    misc = {
        force_default_wallpaper = -1,   -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = true,
        middle_click_paste      = false,
    },
})

-- Keyboard, mouse, and touchpad

hl.config({
    input = {
        kb_layout    = "us",
        kb_variant   = "",
        kb_model     = "",
        kb_options   = "",
        kb_rules     = "",

        follow_mouse = 1,

        sensitivity  = -0.25, -- -1.0 - 1.0, 0 means no modification.

        touchpad     = {
            natural_scroll = true,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})

hl.device({
    name        = "elan06c9:00-04f3:320b-touchpad",
    sensitivity = 0.1,
})
