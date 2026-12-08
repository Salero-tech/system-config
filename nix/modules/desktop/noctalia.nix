{...}: {
  flake.modules.homeManager.noctalia = {
    config,
    pkgs,
    flake-input,
    ...
  }: {
    home.packages = with pkgs; [
      #clipboard
      cliphist
      wl-clipboard
      #screenshot
      grim
      slurp
      tesseract #ocr
      zbar
      curl
      translate-shell
      wl-screenrec
      ffmpeg
      gifski
      jq

      #mirror display
      wl-mirror
    ];

    imports = [
      flake-input.noctalia.homeModules.default
    ];

    programs.noctalia.enable = true;

    # noctalia merges every *.toml in ~/.config/noctalia/ (read-only symlink; edit the repo file instead)
    xdg.configFile."noctalia/noctalia-config.toml".source = ../../../noctalia/noctalia-config.toml;

    theme.templates.noctalia = {
      input = ../../../noctalia/noctalia-theme-matugen.json;
      outputDir = "${config.xdg.configHome}/noctalia/palettes";
      outputName = "noctalia-matugen.json";
      postHook = "${pkgs.noctalia}/bin/noctalia msg color-scheme-set custom noctalia-matugen";
    };
  };
}
