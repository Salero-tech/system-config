{...}: {
  flake.modules.homeManager.dev-tools = {
    config,
    pkgs,
    flake-input,
    ...
  }: {
    imports = [
      flake-input.nix-index-database.homeModules.default
    ];
    programs.nix-index-database.comma.enable = true;

    home.packages = with pkgs; [
      unzip
      ripgrep
      fishPlugins.done
      fishPlugins.fzf-fish
      fishPlugins.forgit
      fishPlugins.hydro
      fzf
      fishPlugins.grc
      grc
      zoxide
      fd
      bat
      eza
      fish
      tldr
      cheat
      httpie
      ripgrep
      jq # used by the claude status line
    ];

    programs.vscode.enable = true;

    programs.lazydocker.enable = true;

    programs.opencode.enable = true;
    programs.claude-code.enable = true;

    programs.direnv = {
      enable = true;
      nix-direnv.enable = true; # schnelles Caching für Nix Flakes
    };

    theme.templates.kitty = {
      input = ../../../kitty/kitty-theme-matugen.conf;
      outputDir = "${config.xdg.configHome}/kitty/themes";
      outputName = "kitty-matugen.conf";
      #postHook = "${pkgs.kitty}/bin/kitty +kitten themes --reload-in=all";
    };

    # read by the "haikalllp.matugen-theme" extension (installed via marketplace,
    # it writes its generated theme into its own dir so it can't live in the nix store)
    theme.templates.vscode-raw = {
      input = ../../../vscode/vscode-colors;
      outputDir = "${config.xdg.cacheHome}/matugen";
      outputName = "vscode-colors";
    };

    theme.templates.vscode-json = {
      input = ../../../vscode/vscode-colors.json;
      outputDir = "${config.xdg.cacheHome}/matugen";
      outputName = "vscode-colors.json";
    };

    theme.templates.opencode = {
      input = ../../../opencode/opencode-theme-matugen.json;
      outputDir = "${config.xdg.configHome}/opencode/themes";
      outputName = "opencode-matugen.json";
    };

    home.file = {
      ".config/kitty" = {
        source = ../../../kitty;
        recursive = true;
      };
      ".config/fish/config.fish" = {
        source = ../../../fish/config.fish;
        recursive = true;
      };
      ".config/fish/functions" = {
        source = ../../../fish/functions;
        recursive = true;
      };
      ".config/cheat/conf.yml" = {
        source = ../../../cheat/conf.yml;
        recursive = true;
      };
      ".agents" = {
        source = ../../../agents;
        recursive = true;
      };
      ".config/opencode/tui.json" = {
        source = ../../../opencode/tui.json;
      };
      ".claude/statusline-command.sh" = {
        source = ../../../claude/statusline-command.sh;
      };
    };
  };
}
