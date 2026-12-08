{
  description = "STM32 Embedded Entwicklungsumgebung";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          name = "stm32-dev";

          packages = [
            pkgs.gnumake
            pkgs.openocd
            pkgs.git
            pkgs.gcc-arm-embedded
            pkgs.usbutils
          ];

          shellHook = ''
            # ARM Compiler Pfad
            export PATH="$PWD/arm-compiler/bin:$PATH"
            export ARM_PRODUCT_DEF="$PWD/arm-compiler/sw/mappings/gold.elmap"

            echo "🔧 STM32 Umgebung geladen (armclang 6.24)"
            echo "   armclang: $(armclang --version 2>&1 | grep Component)"
            echo "   make:     $(make --version | head -1)"
            echo "   openocd:  $(openocd --version 2>&1 | head -1)"
          '';
        };
      }
    );
}