{ lib, config, inputs, ... }:
{
  options.configurations.nixos = lib.mkOption {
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
    nixosConfigurations = lib.flip lib.mapAttrs config.configurations.nixos (
      name: { module }: 
        inputs.nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [ module ];
          specialArgs = { inherit inputs; };
        }
    );
  };
}
