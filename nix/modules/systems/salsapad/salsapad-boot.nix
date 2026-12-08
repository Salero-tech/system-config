{ ... }: {
  flake.modules.nixos.salsaPad-boot = { config, pkgs, ... }: {
  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.initrd.luks.devices."luks-a1fca9f8-e635-4331-a15b-0c98c91b5093".device = "/dev/disk/by-uuid/a1fca9f8-e635-4331-a15b-0c98c91b5093";
  };
}

