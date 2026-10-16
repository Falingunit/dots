hl.config({
    general = {
        gaps_in  = 3,
        gaps_out = 5,

        border_size = 1,

        col = {
            active_border   = { colors = {"#bbb8ff99", "rgba(000000ff)", "#bbb8ff44"}, angle = 50 },
            inactive_border = { colors = {"#bbb8ff11", "rgba(000000ff)", "#bbb8ff00"}, angle = 90 },
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = false,

        -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 10,
        rounding_power = 2,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 0.9,

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = "#000000ff",
        },

        blur = {
            enabled   = true,
            size      = 2,
            passes    = 2,
            vibrancy  = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },
})
