{...}: {
  flake.modules.homeManager.dev-superfile = {
    config,
    pkgs,
    flake-input,
    ...
  }: {
    programs.superfile = {
      enable = true;
    };

    theme.templates.superfile = {
      input = ../../../superfile/superfile-theme-matugen.toml;
      outputDir = "${config.xdg.configHome}/superfile/theme";
      outputName = "superfile-matugen.toml";
      #postHook = "${pkgs.noctalia}/bin/noctalia msg color-scheme-set custom noctalia-matugen";
    };

    xdg.configFile."superfile" = {
      source = ../../../superfile;
      recursive = true;
    };
  };
}
