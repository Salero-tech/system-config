{ ... }:
{
  flake.modules.homeManager.work =  { config, pkgs, ... }:
  {
    home.packages = with pkgs; [
        teams-for-linux
      ];
  };
}