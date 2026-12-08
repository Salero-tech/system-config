# Provides an option for declaring Home Manager configurations.
# These configurations end up as flake outputs under `#homeConfigurations."<name>"`.
{ lib, config, inputs, ... }:
{
  options.configurations.home-manager = lib.mkOption {
    type = lib.types.lazyAttrsOf (
      lib.types.submodule {
        options.module = lib.mkOption {
          type = lib.types.deferredModule;
        };
      }
    );
    default = {};
  };

  config.flake = {
    homeConfigurations = lib.flip lib.mapAttrs config.configurations.home-manager (
      name: { module }: 
        inputs.home-manager.lib.homeManagerConfiguration {
          pkgs = inputs.nixpkgs.legacyPackages.x86_64-linux;
            extraSpecialArgs = { "flake-input" = inputs; };
          modules = [ module ];
        }
    );
  };
}
