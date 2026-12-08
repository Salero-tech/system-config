--##################
--## KEYBINDINGS ###
--##################

-- See https://wiki.hyprland.org/Configuring/Keywords/

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Set programs that you use
local terminal = "kitty"
local fileManager = "nautilus --new-window"
local menu = "noctalia msg"

-- Example binds, see https://wiki.hyprland.org/Configuring/Binds/ for more
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))

hl.bind(mainMod .. " + space", hl.dsp.exec_cmd(menu .. " panel-toggle launcher"))
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(menu .. " panel-toggle launcher '/tm '"))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(menu .. " panel-toggle clipboard"))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd(menu .. " panel-toggle launcher '/bw '"))

--logout
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd(menu .. " panel-toggle session"))

--mirror display
--bind = $mainMod, P, exec, $menu plugin openPanel mirror-mirror

--screen shot
-- i want print to be area selection and mainmod+shift+s should be the same and also save it to the clip board
--$screenshotMenu = $menu plugin openPanel screen-toolkit
local takeScreenshot = menu .. " screenshot-region"
hl.bind("Print", hl.dsp.exec_cmd(takeScreenshot))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(takeScreenshot))
--bind = SHIFT, Print, exec, $screenshotMenu
--bind = $mainMod ALT SHIFT, S, exec, $screenshotMenu

--special keys
-- audio keys
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(menu .. " volume-up"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(menu .. " volume-down"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(menu .. " volume-mute"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd(menu .. " mic-mute"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd(menu .. " media next"), { locked = true })
hl.bind("XF86AudioStop", hl.dsp.exec_cmd(menu .. " media stop"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(menu .. " media stop"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(menu .. " media toggle"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd(menu .. " media previous"), { locked = true })

--brightness keys
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(menu .. " brightness-up"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(menu .. " brightness-down"), { locked = true, repeating = true })

--special
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind(mainMod .. " + ALT + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
-- float/pseudo keep the tiled size by default (way too big), so shrink to 60%
local sizeFactor = 0.6

local function toggleFloat()
    local w = hl.get_active_window()
    if not w then return end
    if w.floating then
        hl.dispatch(hl.dsp.window.float({ action = "disable" }))
        return
    end
    local m = w.monitor
    hl.dispatch(hl.dsp.window.float({ action = "enable" }))
    hl.dispatch(hl.dsp.window.resize({
        x = math.floor(m.width / m.scale * sizeFactor),
        y = math.floor(m.height / m.scale * sizeFactor),
    }))
    hl.dispatch(hl.dsp.window.center())
end

local pseudoWindows = {}
local function togglePseudo()
    local w = hl.get_active_window()
    if not w or w.floating then return end
    hl.dispatch(hl.dsp.window.pseudo())
    if pseudoWindows[w.address] then
        pseudoWindows[w.address] = nil
        return
    end
    pseudoWindows[w.address] = true
    hl.dispatch(hl.dsp.window.resize({
        x = math.floor(w.size.x * sizeFactor),
        y = math.floor(w.size.y * sizeFactor),
    }))
end

hl.bind(mainMod .. " + Y", toggleFloat)
hl.bind(mainMod .. " + X", togglePseudo)
--bind = $mainMod ALT, Z, togglesplit, # dwindle

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- Move active window with mainMod + ALT + arrow keys
hl.bind(mainMod .. " + ALT + left", hl.dsp.window.move({ direction = "l" }))
hl.bind(mainMod .. " + ALT + right", hl.dsp.window.move({ direction = "r" }))
hl.bind(mainMod .. " + ALT + up", hl.dsp.window.move({ direction = "u" }))
hl.bind(mainMod .. " + ALT + down", hl.dsp.window.move({ direction = "d" }))

-- Move focus with mainMod + HJKL (Vim style)
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))

-- Move active window with mainMod + ALT + HJKL (Vim style)
hl.bind(mainMod .. " + ALT + H", hl.dsp.window.move({ direction = "l" }))
hl.bind(mainMod .. " + ALT + L", hl.dsp.window.move({ direction = "r" }))
hl.bind(mainMod .. " + ALT + K", hl.dsp.window.move({ direction = "u" }))
hl.bind(mainMod .. " + ALT + J", hl.dsp.window.move({ direction = "d" }))

-- Switch workspaces with mainMod + [0-9]
hl.bind(mainMod .. " + 1", hl.dsp.focus({ workspace = 1 }))
hl.bind(mainMod .. " + 2", hl.dsp.focus({ workspace = 2 }))
hl.bind(mainMod .. " + 3", hl.dsp.focus({ workspace = 3 }))
hl.bind(mainMod .. " + 4", hl.dsp.focus({ workspace = 4 }))
hl.bind(mainMod .. " + 5", hl.dsp.focus({ workspace = 5 }))
hl.bind(mainMod .. " + 6", hl.dsp.focus({ workspace = 6 }))
hl.bind(mainMod .. " + 7", hl.dsp.focus({ workspace = 7 }))
hl.bind(mainMod .. " + 8", hl.dsp.focus({ workspace = 8 }))
hl.bind(mainMod .. " + 9", hl.dsp.focus({ workspace = 9 }))
hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = 10 }))

-- Move active window to a workspace with mainMod + ALT + [0-9]
hl.bind(mainMod .. " + ALT + 1", hl.dsp.window.move({ workspace = 1 }))
hl.bind(mainMod .. " + ALT + 2", hl.dsp.window.move({ workspace = 2 }))
hl.bind(mainMod .. " + ALT + 3", hl.dsp.window.move({ workspace = 3 }))
hl.bind(mainMod .. " + ALT + 4", hl.dsp.window.move({ workspace = 4 }))
hl.bind(mainMod .. " + ALT + 5", hl.dsp.window.move({ workspace = 5 }))
hl.bind(mainMod .. " + ALT + 6", hl.dsp.window.move({ workspace = 6 }))
hl.bind(mainMod .. " + ALT + 7", hl.dsp.window.move({ workspace = 7 }))
hl.bind(mainMod .. " + ALT + 8", hl.dsp.window.move({ workspace = 8 }))
hl.bind(mainMod .. " + ALT + 9", hl.dsp.window.move({ workspace = 9 }))
hl.bind(mainMod .. " + ALT + 0", hl.dsp.window.move({ workspace = 10 }))

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + ALT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
-- Resize active window with mainMod + CTRL + HJKL (Vim style)
hl.bind(mainMod .. " + CTRL + H", hl.dsp.window.resize({ x = -20, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + L", hl.dsp.window.resize({ x = 20, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + K", hl.dsp.window.resize({ x = 0, y = -20, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + J", hl.dsp.window.resize({ x = 0, y = 20, relative = true }), { repeating = true })

-- Resize active window with mainMod + CTRL + arrow keys
hl.bind(mainMod .. " + CTRL + left", hl.dsp.window.resize({ x = -20, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + right", hl.dsp.window.resize({ x = 20, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + up", hl.dsp.window.resize({ x = 0, y = -20, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + down", hl.dsp.window.resize({ x = 0, y = 20, relative = true }), { repeating = true })

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag())
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize())

