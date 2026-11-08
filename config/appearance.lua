hl.config({
    general = {
        gaps_in  = 3,
        gaps_out = 5,

        border_size = 1,

        col = {
            active_border   = { colors = {"#d2b8ff99", "rgba(000000ff)", "#bbb8ff44"}, angle = 45 },
            inactive_border = { colors = {"#5c526f99", "rgba(000000ff)", "#2a2a3a44"}, angle = 135 },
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
            color        = "#000000ff",
        },

        blur = {
            enabled   = true,
            size      = 5,
            passes    = 2,
            vibrancy  = 0.5,
            variant   = "heat_shimmer",
        },

        motion_blur = {
            enabled = true,
            samples = 5,
        }
    },

    animations = {
        enabled = true,
    },
})

