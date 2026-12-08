{ ... }:
{
  flake.modules.homeManager.dev-xplr = { config, pkgs, flake-input, ... }: {
    programs.xplr = {
      enable = true;

      # pinned to commits: a branch name + fixed hash breaks once upstream moves
      plugins = {
        tree-view = pkgs.fetchFromGitHub {
          owner = "sayanarijit";
          repo = "tree-view.xplr";
          rev = "b3afe823457e862c1a76c6b52cf3f99d5e8cf45d";
          hash = "sha256-K9jGsF1Zt/wN3ggqJyvtlK2zs/CbCkcb/GBU6V7A37U=";
        };
        iconTheme = pkgs.fetchFromGitLab {
          owner = "hartang/xplr";
          repo = "web-devicons.xplr";
          rev = "6ffb691e80b5284c49cbd29d5e3996de1f3a6cfe";
          hash = "sha256-nuvvUxUTrznKOqE1+lHCPcZd5zkPUoF/OMfT4HgvCis=";
        };
      };
      # keep minimal, we symlink config instead (same as nvim)
      extraConfig = ''
        package.path = "${config.xdg.configHome}/xplr/lua/?.lua;" .. package.path
        require("config")
      '';
    };

    xdg.configFile."xplr" = {
      source = ../../../xplr;
      recursive = true;
    };
  };
}
