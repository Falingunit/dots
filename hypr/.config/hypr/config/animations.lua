-- Animation defaults; individual entries can override enabled.
local function animation(leaf, options)
    options.leaf = leaf
    if options.enabled == nil then
        options.enabled = true
    end
    hl.animation(options)
end

hl.config({ animations = { enabled = true } })

-- https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

-- Springs
hl.curve("easy", { type = "spring", mass = 1, stiffness = 238.1191, dampening = 24.21279333 })
hl.curve("faster", { type = "spring", mass = 0.75, stiffness = 550, dampening = 45 })

animation("global", { speed = 10, bezier = "default" })
animation("border", { speed = 5.39, bezier = "easeOutQuint" })
animation("windows", { speed = 4.79, spring = "easy" })
animation("windowsIn", { speed = 4.1, spring = "easy", style = "popin 87%" })
animation("windowsOut", { speed = 1.49, bezier = "linear", style = "popin 87%" })
animation("fadeIn", { speed = 1.73, bezier = "almostLinear" })
animation("fadeOut", { speed = 1.46, bezier = "almostLinear" })
animation("fade", { speed = 3.03, bezier = "quick" })
animation("layers", { speed = 3.81, bezier = "easeOutQuint" })
animation("layersIn", { speed = 4, bezier = "easeOutQuint", style = "fade" })
animation("layersOut", { speed = 1.5, bezier = "linear", style = "fade" })
animation("fadeLayersIn", { speed = 1.79, bezier = "almostLinear" })
animation("fadeLayersOut", { speed = 1.39, bezier = "almostLinear" })
animation("workspaces", { speed = 1.94, bezier = "almostLinear", style = "fade" })
animation("workspacesIn", { speed = 1.21, spring = "faster", style = "slide" })
animation("workspacesOut", { speed = 1.94, spring = "faster", style = "slidefade" })
animation("zoomFactor", { speed = 7, bezier = "quick" })
