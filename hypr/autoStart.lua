--################
--## AUTOSTART ###
--################

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this


hl.on("hyprland.start", function()
    -- system stuff
    hl.exec_cmd("dbus-update-activation-environment --systemd --all")
    hl.exec_cmd("systemctl --user start hyprland-session.target")

    -- Kill old GNOME Online Accounts daemon and restart them to ensure they connect to the current keyring
    -- Update D-Bus environment for GNOME apps (keyring is started by PAM)
    hl.exec_cmd("pkill -u $USER goa-daemon & pkill -u $USER goa-identity-service & sleep 1 & goa-daemon &")
    -- Start evolution alarm notify for calendar notifications
    hl.exec_cmd("bash -c \"$(find /nix/store -name 'evolution-alarm-notify' -type f 2>/dev/null | head -1)\" &")

    -- start enviroment
    hl.exec_cmd("systemctl --user start hyprpolkitagent &")
    hl.exec_cmd("noctalia &")

    -- Start Nextcloud client
    hl.exec_cmd("nextcloud --background &")

    --start kde connect
    hl.exec_cmd("kdeconnect-indicator &")

    -- vpn auto connect
    hl.exec_cmd("nmcli connection up home &")
end)

