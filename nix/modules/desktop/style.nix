{...}: {
  flake.modules.homeManager.style = {
    config,
    pkgs,
    inputs,
    ...
  }: {
    theme.templates.gtk3 = {
      input = ../../../gtk/gtk-theme-matugen.css;
      outputName = "gtk3-theme-matugen.css";
      outputDir = "${config.xdg.configHome}/gtk-3.0";
      postHook = "${pkgs.noctalia}/bin/noctalia msg theme-mode-toggle && sleep 0.5 && ${pkgs.noctalia}/bin/noctalia msg theme-mode-toggle";
    };

    theme.templates.gtk4 = {
      input = ../../../gtk/gtk-theme-matugen.css;
      outputName = "gtk4-theme-matugen.css";
      outputDir = "${config.xdg.configHome}/gtk-4.0";
      postHook = "${pkgs.noctalia}/bin/noctalia msg theme-mode-toggle && sleep 0.5 && ${pkgs.noctalia}/bin/noctalia msg theme-mode-toggle";
    };

    home.packages = with pkgs; [
      libsForQt5.qt5ct
      qt6Packages.qt6ct
      adw-gtk3
    ];

    home.sessionVariables = {
      # EDITOR = "emacs";
      XCURSOR_THEME = "Bibata-Modern-Ice";
      XCURSOR_SIZE = "24";
      #QT_QPA_PLATFORMTHEME = "qt6ct"; # Use qt6ct for Qt6 apps
    };

    gtk = {
      enable = true;
      theme = {
        name = "adw-gtk3-dark";
        package = pkgs.adw-gtk3;
      };

      gtk3.extraCss = ''
        @import url("gtk3-theme-matugen.css");
      '';
      gtk4.extraCss = ''
        @import url("gtk4-theme-matugen.css");
      '';

      cursorTheme = {
        name = "Bibata-Modern-Ice";
        size = 24;
        package = pkgs.bibata-cursors;
      };
    };

    # live reload: the qt*ct plugin in running apps watches ~/.config/qt*ct/ (dir entries only,
    # 3s debounce) and re-reads the palette, so add+remove a dummy file there after regenerating
    theme.templates.qt5ct = {
      input = ../../../qt/qtct-colors-matugen.conf;
      outputDir = "${config.xdg.configHome}/qt5ct/colors";
      outputName = "matugen.conf";
      postHook = "${pkgs.coreutils}/bin/touch ${config.xdg.configHome}/qt5ct/.reload && ${pkgs.coreutils}/bin/rm ${config.xdg.configHome}/qt5ct/.reload";
    };

    theme.templates.qt6ct = {
      input = ../../../qt/qtct-colors-matugen.conf;
      outputDir = "${config.xdg.configHome}/qt6ct/colors";
      outputName = "matugen.conf";
      postHook = "${pkgs.coreutils}/bin/touch ${config.xdg.configHome}/qt6ct/.reload && ${pkgs.coreutils}/bin/rm ${config.xdg.configHome}/qt6ct/.reload";
    };

    qt = {
      enable = true;
      platformTheme.name = "qtct";
      style.name = "breeze"; # or "kvantum" if you prefer

      # use the matugen palette (qt*ct.conf become read-only, the qt*ct GUI can't save)
      qt5ctSettings.Appearance = {
        custom_palette = true;
        color_scheme_path = "${config.xdg.configHome}/qt5ct/colors/matugen.conf";
      };
      qt6ctSettings.Appearance = {
        custom_palette = true;
        color_scheme_path = "${config.xdg.configHome}/qt6ct/colors/matugen.conf";
      };
    };
  };
}
