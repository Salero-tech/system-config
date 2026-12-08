{ ... }:
{
  flake.modules.homeManager.dev-scriptTemplates = { config, pkgs, ... }: {
    home.file = {
        ".config/scripts" = {
          source = ../../../scripts;
          recursive = true;
        };
    };
  };
}
