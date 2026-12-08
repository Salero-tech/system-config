{...}: {
  flake.modules.homeManager.dev-tmux = {
    config,
    pkgs,
    ...
  }: {
    theme.templates.tmux = {
      input = ../../../tmux/template-tmux-theme-matugen.conf;
      outputName = "tmux-matugen.conf";
      outputDir = "${config.xdg.configHome}/tmux";
      postHook = "${pkgs.tmux}/bin/tmux source-file ~/.config/tmux/tmux.conf";
    };

    home.packages = [pkgs.tmux];

    # Dotfile style: symlink the whole folder (tmux.conf sources the rest).
    # recursive = true links file by file, so matugen can still write
    # tmux-matugen.conf into ~/.config/tmux.
    home.file.".config/tmux" = {
      source = ../../../tmux;
      recursive = true;
    };
  };
}
