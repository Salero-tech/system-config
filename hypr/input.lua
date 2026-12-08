--############
--## INPUT ###
--############

-- https://wiki.hyprland.org/Configuring/Variables/#input


hl.config({
    input = {
        kb_layout = "ch",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        kb_rules = "",
        numlock_by_default = false,
        follow_mouse = 1,
        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.
        touchpad = {
            natural_scroll = false,
        },
        sensitivity = 1,
        accel_profile = "flat",
    },
    -- https://wiki.hyprland.org/Configuring/Variables/#gestures
    --gestures {
    --    workspace_swipe = false
    --}
    -- Example per-device config
    -- See https://wiki.hyprland.org/Configuring/Keywords/#per-device-input-configs for more
})

