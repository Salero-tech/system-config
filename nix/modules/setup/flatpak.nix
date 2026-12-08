{ inputs, ... }:
{
  flake.modules.homeManager.flatpak = { config, pkgs, lib, ... }:
  {
    imports = [ inputs.nix-flatpak.homeManagerModules.nix-flatpak ];

    # Enable the flatpak service in your home-manager config
    services.flatpak = {
      enable = true;
      # Optional: Configure automatic updates
      update = {
        onActivation = false; # Set to true if you want updates on each activation
        auto = {
          enable = true;
          onCalendar = "weekly"; # Default value
        };
      };
      
      # Optional: Add additional remotes
      # Note: flathub is added by default
      #remotes = lib.mkOptionDefault [
      #  {
      #  name = "flathub-beta";
      #  location = "https://flathub.org/beta-repo/flathub-beta.flatpakrepo";
      #}
      #];
    };
  };
}