{ ... }: {
  flake.modules.nixos.printer =
{ config, pkgs, ... }:
{
  services.printing.enable = true;
  services.printing.drivers = with pkgs; [
    gutenprint
    splix
  ];


  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

};
}
