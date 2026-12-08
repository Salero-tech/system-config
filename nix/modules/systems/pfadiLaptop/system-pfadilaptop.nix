{ config, ... }:
{
  configurations.home-manager.pfadiLaptop.module = {
    imports =  with config.flake.modules.homeManager;[
      dev-git
      #dev-nvim
      #dev-tmux
      dev-tools

      hyprland
      noctalia
      default-apps
      software
      flatpak
      zen-browser
      #work
      style
      matugen
      mail
      error
     ];

    home.username = "jan";
    home.homeDirectory = "/home/jan";
    home.stateVersion = "24.05";
    nixpkgs.config.allowUnfree = true;
    programs.home-manager.enable = true;
  };

  configurations.nixos.pfadiLaptop.module = {
    networking.hostName = "pfadiLaptop";
  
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
      #virtualization
      hyprland

      #machine
      user
      pfadilaptop-hardware
      pfadilaptop-boot
    ];
  };
}
