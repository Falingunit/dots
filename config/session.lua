-- Monitor defaults
hl.monitor({
    output   = "eDP-1",
    mode     = "preferred",
    position = "auto-center-down",
    scale    = 1,
})

hl.monitor({
    output   = "HDMI-A-1",
    mode     = "highrr",
    position = "auto-center-up",
    scale    = 1,
})

-- Any other monitor mirrors eDP-1
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = 1,
    mirror   = "eDP-1",
})

-- Environment
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Give Qt applications one consistent dark palette and widget style.
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

-- Disable GTK apps from specifying background effect regions
hl.env("GDK_WAYLAND_DISABLE", "ext_background_effect_manager_v1")

-- Force GTK apps to use desktop portal's file picker etc.
hl.env("GTK_USE_PORTAL", 1)

-- Startup applications
hl.on("hyprland.start", function()
    hl.exec_cmd("nm-applet")
    hl.exec_cmd("steam -silent", { workspace = "special:magic silent" })
    hl.exec_cmd("discord --start-minimized", { workspace = "special:magic silent" })
    hl.exec_cmd("noctalia")
end)
