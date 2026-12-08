{...}: {
  flake.modules.nixos.hyprland = {
    config,
    pkgs,
    ...
  }: {
    programs.hyprland.enable = true;

    systemd.user.targets.hyprland-session = {
      description = "hyprland compositor session";
      bindsTo = ["graphical-session.target"];
      wants = ["graphical-session-pre.target"];
      after = ["graphical-session-pre.target"];
    };

    #login screen
    services.displayManager.ly.enable = true;
    security.pam.services.ly.enableGnomeKeyring = true;
    security.pam.services.hyprlock.enableGnomeKeyring = true;

    # gnome apps stuff
    services.gvfs.enable = true;
    #key ring for applications like nextcloud
    programs.dconf.enable = true;
    services.gnome.evolution-data-server.enable = true;
    # optional to use google/nextcloud calendar
    services.gnome.gnome-online-accounts.enable = true;
    # optional to use google/nextcloud calendar
    services.gnome.gnome-keyring.enable = true;

    #noctalia
    services.power-profiles-daemon.enable = true;
    services.upower.enable = true;

    programs.kdeconnect.enable = true;

    security.polkit.enable = true;
  };

  flake.modules.homeManager.hyprland = {
    config,
    pkgs,
    flake-input,
    ...
  }: {
    theme.templates.hyprland = {
      input = ../../../hypr/hypr-theme-matugen.lua;
      outputName = "hyprland-theme-matugen.lua";
      outputDir = "${config.xdg.configHome}/hypr";
      postHook = "${pkgs.hyprland}/bin/hyprctl reload";
    };

    home.packages = with pkgs; [
      nerd-fonts.fira-code
      nerd-fonts.jetbrains-mono
      nerd-fonts.noto
      gnome-control-center
      gsettings-desktop-schemas
      glib # provides gsettings itself

      #remove later
      overskride
      networkmanagerapplet

      #phone control
      scrcpy
      sshfs
      android-tools
    ];

    services.hyprpolkitagent.enable = true;

    fonts.fontconfig.enable = true;
    dconf.settings = {
      "org/gnome/evolution-data-server/calendar" = {
        notify-with-tray = true;
      };
    };
    home.file = {
      ".config/hypr" = {
        source = ../../../hypr;
        recursive = true;
        force = true;
      };
    };
  };
}
