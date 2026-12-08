{ ... }:
{
  flake.modules.homeManager.error = { config, pkgs, ... }: {
    programs.git.signing.format = null;
    gtk.gtk4.theme = null;
    xdg.userDirs.setSessionVariables = false;
  };
}