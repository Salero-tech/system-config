{ config, inputs, ... }:
{
  flake.modules.nixos.user = { config, pkgs, ... }:{
    users.users.jan = {
      isNormalUser = true;
      description = "jan";
      extraGroups = [ "networkmanager" "wheel" "input" "plugdev" "dialout" "docker" "disk"];
    };
  };
}