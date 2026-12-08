hl.window_rule({
    name = "gtk file dialog",
    match = { class = "^xdg-desktop-portal-gtk$" },
    float = true,
    center = true,
    size = {"(monitor_w*0.5)", "(monitor_h*0.6)"},
})

hl.window_rule({
    name = "calculator",
    match = { class = "org.gnome.Calculator" },
    float = true,
})

hl.window_rule({
    name = "scrcpy",
    match = { class = ".scrcpy-wrapped" },
    float = true,
    size = {"(monitor_w*0.2)", "(monitor_h*0.6)"},
})

-- kitty requests maximize on open, which stops it tiling
hl.window_rule({
    name = "kitty no maximize",
    match = { class = "^kitty$" },
    suppress_event = "maximize",
})
