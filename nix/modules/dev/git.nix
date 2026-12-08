{ ... }:
{
  flake.modules.homeManager.dev-git = { config, pkgs, ... }: {
    programs.git = {
      enable = true;
      settings.user = {
        name = "Salero-tech";
        email = "you@example.com";
      }; 
    };

    programs.lazygit = {
      enable = true;
      enableFishIntegration = true;
      enableBashIntegration = true;
    };

    programs.gh.enable = true;
  };
}