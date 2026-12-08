{ ... }: {
  flake.modules.nixos.keyboard =
{ config, pkgs, ...  }:

{
  services.kanata = {
    enable = true;
    keyboards.default.configFile = ../../../keyboard/default.kbd;
  };
};
}
