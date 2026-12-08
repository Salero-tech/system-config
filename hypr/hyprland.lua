-- This is an example Hyprland config file.
-- Refer to the wiki for more information.
-- https://wiki.hyprland.org/Configuring/


-- hostname dependent stuff
local f = io.open("/etc/hostname", "r")
local hostname = f and f:read("*l") or nil
if f then f:close() end

print("[monitors.lua] detected hostname: " .. tostring(hostname))

if hostname == "nixDesktop" then
    require("devices.nixDesktop")
elseif hostname == "salsaPad" then
    require("devices.salsaPad")
elseif hostname == "pfadiLaptop" then
    require("devices.pfadiLaptop")
end


require("autoStart")
require("lookFeel")
require("input")
require("binds")
require("theme")
require("windowRules")



--############################
--## ENVIRONMENT VARIABLES ###r
--############################

-- See https://wiki.hyprland.org/Configuring/Environment-variables/

hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")


