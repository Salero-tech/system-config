{ ... }:
{
  flake.modules.homeManager.media = { config, pkgs, flake-input, ... }: {
    programs.obs-studio = {
        plugins = with pkgs.obs-studio-plugins; [
            wlrobs
            obs-backgroundremoval
            obs-pipewire-audio-capture
            distroav
        ];
    };
      home.packages = with pkgs; [
        blender
      ];
  };
}
