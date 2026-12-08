{ ... }:
{
  flake.modules.homeManager.software = { config, pkgs, ... }:
  {
    services.flatpak.packages = [
      "com.bambulab.BambuStudio"

      # standard
      "io.github.nokse22.Exhibit" # 3d
      "be.alexandervanhee.gradia" # screenshot annotations
      "io.gitlab.adhami3310.Footage" # video trimmer
      "org.gnome.Decibels" # audio player
      "org.gnome.Showtime" # video player
    ];
    #programs.firefox.enable = true;

    # enable in Obsidian: Settings → Appearance → CSS snippets → matugen
    theme.templates.obsidian = {
      input = ../../../obsidian/obsidian-theme-matugen.css;
      outputDir = "${config.home.homeDirectory}/Nextcloud/knowledge/.obsidian/snippets";
      outputName = "matugen.css";
    };

    # The home.packages option allows you to install Nix packages into your
    # environment.

    home.packages = with pkgs; [
      adwaita-icon-theme
      
      ferdium
      threema-desktop
      spotify
      audacity
      discord
      bitwarden-desktop
      bitwarden-cli
      wtype
      gimp
      

      #dif
      obsidian
      nextcloud-client
      
      #standard
      gnome-calculator # calculator
      errands # todo list
      eog # image viewer
      resources # task monitoring
      sly # image color correct
      packet # quickshare
      hyprpwcenter # audio manager
      gnome-text-editor # edit text
      papers # view pdfs
      stirling-pdf-desktop # pdf editor
      pdfarranger # edit pdfs
      gnome-calendar # calendar
      gnome-clocks # alarms and timers
      snapshot # cam tool
      vlc
      libreoffice
      p7zip
      #audio
      #helvum
      easyeffects

      #printing
      simple-scan
      system-config-printer
    ];

     home.file = {
      ".local/share/nautilus-python/extensions" = {
        source = ../../../nautilus-python;
        recursive = true;
      };
     };

    programs.obs-studio.enable = true;
  };
    flake.modules.nixos.software = { config, pkgs, ...  }:{
      environment.systemPackages = with pkgs; [
        kitty
        nautilus
        nautilus-python
      ];

      programs.nautilus-open-any-terminal = {
        enable = true;
        terminal = "kitty";
      };
  };
}
