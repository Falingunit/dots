local palette = require("config.palette")

hl.config({
    general = {
        gaps_in  = 3,
        gaps_out = 5,

        border_size = 1,

        col = {
            active_border = {
                colors = { palette.border_active, palette.black, palette.border_active_end },
                angle = 45,
            },
            inactive_border = {
                colors = { palette.border_muted, palette.black, palette.border_muted_end },
                angle = 135,
            },
        },

        -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 5,
        rounding_power = 2,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 0.9,

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = palette.black,
        },

        blur = {
            enabled   = true,
            size      = 5,
            passes    = 2,
            vibrancy  = 0.5,
            variant   = 7, -- "heat_shimmer"
        },
    },
})
