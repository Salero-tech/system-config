{...}: {
  flake.modules.homeManager.matugen = {
    config,
    lib,
    pkgs,
    ...
  }: let
    toml = pkgs.formats.toml {};
  in {
    options.theme = {
      wallpaper = lib.mkOption {
        type = lib.types.path;
      };

      templates = lib.mkOption {
        default = {};

        type = lib.types.attrsOf (
          lib.types.submodule ({name, ...}: {
            options = {
              input = lib.mkOption {
                type = lib.types.path;
              };

              outputDir = lib.mkOption {
                type = lib.types.path;
              };

              outputName = lib.mkOption {
                type = lib.types.str;
                default = name;
              };

              preHook = lib.mkOption {
                type = lib.types.nullOr lib.types.str;
                default = null;
              };

              postHook = lib.mkOption {
                type = lib.types.nullOr lib.types.str;
                default = null;
              };
            };
          })
        );
      };
    };

    config = {
      home.packages = [
        pkgs.matugen
      ];

      home.file = {
        ".config/themes" = {
          source = ../../../themes;
          recursive = true;
          force = true;
        };
      };

      xdg.configFile."matugen/config.toml".source = toml.generate "matugen-config.toml" {
        config = {};

        templates =
          lib.mapAttrs (
            _: template:
              {
                input_path = "${template.input}";
                output_path = "${template.outputDir}/${template.outputName}";
              }
              // lib.optionalAttrs (template.preHook != null) {
                pre_hook = builtins.toString template.preHook;
              }
              // lib.optionalAttrs (template.postHook != null) {
                post_hook = builtins.toString template.postHook;
              }
          )
          config.theme.templates;
      };

      home.activation.matugen = lib.hm.dag.entryAfter ["writeBoundary"] ''
        ${pkgs.matugen}/bin/matugen json "${config.xdg.configHome}/themes/nord-deep.json"
      '';
    };
  };
}
