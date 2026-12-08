{ ... }: {
  flake.modules.nixos.udev =
{ config, pkgs, ... }:
{
  services.udev.packages = with pkgs; [
    qmk-udev-rules
    # only include packages here if they provide extra udev rules
    qmk
    qmk_hid
    via
    vial
  ];

  environment.systemPackages = with pkgs; [
    qmk
    qmk-udev-rules # allows qmk CLI use
    qmk_hid
    via
    vial
  ];
}
;
}
