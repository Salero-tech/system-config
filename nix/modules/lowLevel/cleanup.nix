{ ... }: {
  flake.modules.nixos.cleanup =
{ config, pkgs, ... }:
{
  # Automatic garbage collection
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };
}
;
}
