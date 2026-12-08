{ config, ... }:
{  configurations.home-manager.salsaPad.module = {
    imports =  with config.flake.modules.homeManager;[
      dev-git
      dev-nvim
      dev-xplr
      dev-fileview
      dev-superfile
      dev-tmux
      dev-tools
      dev-ai
      dev-scriptTemplates

      hyprland
      noctalia
      matugen
      default-apps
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

  configurations.nixos.salsaPad.module = {
    networking.hostName = "salsaPad";
  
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
      salsaPad-hardware
      salsaPad-boot
      biometrcis
      game
    ];
  };
}
