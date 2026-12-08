------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
hl.monitor({
    output   = "DP-1",
    mode     = "2560x1440@165",
    position = "0x0",
    scale    = "1",
})

hl.monitor({
    output   = "DP-2",
    mode     = "1920x1080@144",
    position = "-1920x180",
    scale    = "1",
})

hl.monitor({
    output   = "HDMI-A-1",
    mode     = "1920x1080@75",
    position = "2560x-100",
    scale    = "1",
    transform = 3,
})

hl.workspace_rule({
    workspace = "1",
    monitor = "DP-1",
    default = true,
})

hl.workspace_rule({
    workspace = "8",
    monitor = "DP-2",
    default = true,
})

hl.workspace_rule({
    workspace = "9",
    monitor = "HDMI-A-1",
    default = true,
})
