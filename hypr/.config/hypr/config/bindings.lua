local programs = require("config.programs")
local commands = require("config.commands")

local main_mod = "SUPER"

-- These helpers add the main modifier. Use hl.bind for bare keys or other modifiers.
local function bind(key, action, options)
    hl.bind(main_mod .. " + " .. key, action, options)
end

local function launch(key, command, options)
    bind(key, hl.dsp.exec_cmd(command), options)
end

-- Launcher and session actions
launch("SUPER_L", commands.menu, { release = true })
launch("L", commands.lock)
launch("X", commands.kill_selected)

-- Application shortcuts: add a key and command here.
local applications = {
    { key = "T", command = programs.terminal },
    { key = "B", command = programs.browser },
    { key = "E", command = programs.file_manager },
}

for _, app in ipairs(applications) do
    launch(app.key, app.command)
end

-- Window actions
bind("V", hl.dsp.window.float({ action = "toggle" }))
bind("Q", hl.dsp.window.close())
bind("J", hl.dsp.layout("togglesplit"))
hl.bind("CTRL + ALT + SHIFT + X", hl.dsp.exec_cmd(commands.shutdown))

-- Move focus with the main modifier + arrow keys.
for _, direction in ipairs({ "left", "right", "up", "down" }) do
    bind(direction, hl.dsp.focus({ direction = direction }))
end

-- Switch workspaces with main modifier + [0-9]
-- Move active window to a workspace with main modifier + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    bind(key, hl.dsp.focus({ workspace = i }))
    bind("SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Special workspace (scratchpad)
bind("TAB", hl.dsp.workspace.toggle_special("magic"))
bind("SHIFT + TAB", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with main modifier + scroll
bind("mouse_down", hl.dsp.focus({ workspace = "e+1" }))
bind("mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with main modifier + LMB/RMB and dragging
bind("mouse:272", hl.dsp.window.drag(), { mouse = true })
bind("mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
    { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
    { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
    { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
    { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

launch("S", commands.screenshot)

-- Disable keyboard
-- F8 = disable keyboard input
hl.bind("F8", hl.dsp.submap("keyboard_disabled"))

hl.define_submap("keyboard_disabled", function()
    -- F8 = re-enable keyboard
    hl.bind("F8", hl.dsp.submap("reset"))

    -- swallow every other key
    hl.bind("catchall", function()
        -- intentionally do nothing
    end)
end)
