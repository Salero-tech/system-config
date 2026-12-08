{ ... }:
{
  flake.modules.homeManager.dev-ai = { config, pkgs, flake-input, ... }: {

    home.packages = [
      flake-input.lmstudio.packages.${pkgs.system}.default
    ];

    
  };

  flake.modules.nixos.ai-amd = { config, pkgs, ... }: {
    hardware.graphics.extraPackages = with pkgs; [
      rocmPackages.clr.icd
    ];
  };
}