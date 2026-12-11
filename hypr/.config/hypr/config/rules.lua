local palette = require("config.palette")

-- Decrease border intensity when one window exists
hl.window_rule({
    name        = "less-intense-borders-on-w[tv1]",
    match       = { float = false, workspace = "w[tv1]" },
    border_size = 1,
    border_color = { colors = {palette.border_muted, palette.border_muted, palette.border_muted_end}, angle = 45 },
})

-- Focus satty always for screenshots
hl.window_rule({
    name        = "satty-always-focus",
    match       = { class = "^com.gabm.satty$" },
    stay_focused = true,
    dim_around  = true,
})

hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

hl.window_rule({
    -- Fix some dragging issues with XWayland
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

-- Satty 
hl.window_rule({
    name = "satty",
    match = { class = "com.gabm.satty" },

    float = true,
    center = true,
    size = {
        "monitor_w * 0.8",
        "monitor_h * 0.8",
    },
})
