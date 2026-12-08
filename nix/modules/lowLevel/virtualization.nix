{ ... }: {
  flake.modules.nixos.virtualization =
{ config, pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;
  #virtualisation.virtualbox.host.enable = true;
  #virtualisation.virtualbox.host.enableExtensionPack = true;
  #virtualisation.virtualbox.host.enableKvm = false;
  #users.extraGroups.vboxusers.members = [ "jan" ];

  virtualisation.docker.enable = true;

};
}
