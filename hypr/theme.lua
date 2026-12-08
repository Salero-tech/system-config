local colors = dofile(os.getenv("HOME") .. "/.config/hypr/hyprland-theme-matugen.lua")

hl.config({
    general = {
        col = {
            active_border = colors.primary,
            inactive_border = colors.surface_container,
        },
    },

    group = {
        col = {
            border_active = colors.primary,
            border_inactive = colors.surface_container,

            border_locked_active = colors.error,
            border_locked_inactive = colors.surface_container,
        },

        groupbar = {
            col = {
                active = colors.primary,
                inactive = colors.surface_container,

                locked_active = colors.error,
                locked_inactive = colors.surface_container,
            },
        },
    },
})
