{ ... }: {
  flake.modules.nixos.pfadilaptop-boot = { config, pkgs, ... }: {
    # Bootloader.
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    boot.initrd.luks.devices."luks-fca343af-8681-4d95-87b3-7ca7848cc5d9".device = "/dev/disk/by-uuid/fca343af-8681-4d95-87b3-7ca7848cc5d9";

    # Use latest kernel.
    boot.kernelPackages = pkgs.linuxPackages_latest;

    networking.networkmanager.wifi.powersave = false;
  };
}
