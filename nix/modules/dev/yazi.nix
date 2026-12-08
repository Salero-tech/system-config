{ ... }:
{
  flake.modules.homeManager.dev-yazi = { config, pkgs, flake-input, ... }:
    let
      tree-yazi = pkgs.fetchFromGitHub {
        owner = "jadonwb";
        repo = "tree.yazi";
        rev = "main";
        hash = "sha256-1+UafzbaCVYiJkRY5Zq4O30r2dIYvKjyGh4NT1wB5Rs=";
      };
    in
    {
      programs.yazi = {
        enable = true;

        plugins = {
          toggle-pane.package = pkgs.yaziPlugins.toggle-pane;
          tree.package = tree-yazi;
        };
      };

      xdg.configFile."yazi" = {
        source = ../../../yazi;
        recursive = true;
      };
    };
}
