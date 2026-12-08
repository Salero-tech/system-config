{ config, ... }:
{  configurations.home-manager.nixDesktop.module = {
    imports =  with config.flake.modules.homeManager;[
      dev-git
      dev-nvim
      dev-tmux
      dev-tools
      dev-ai
      dev-xplr
      dev-fileview
      dev-yazi
      dev-superfile

      hyprland
      noctalia
      matugen
      default-apps
      #media
      software
      flatpak
      zen-browser
      work
      style
      mail
      error
     ];

    home.username = "jan";
    home.homeDirectory = "/home/jan";
    home.stateVersion = "24.05";
    nixpkgs.config.allowUnfree = true;
    programs.home-manager.enable = true;
  };

  configurations.nixos.nixDesktop.module = {
    networking.hostName = "nixDesktop";
  
    imports = with config.flake.modules.nixos; [
      bluetooth
      cleanup
      keyboard
      libWrapper  
      locale
      misc
      networking
      software
      #powerprofile
      printer
      udev
      virtualization
      hyprland
      ai-amd

      #machine
      user
      desktop-hardware
      desktop-boot
      game
    ];
  };
}
