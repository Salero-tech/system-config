{
  description = "Basic dev shell template";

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
          # Tools available inside the shell
          packages = with pkgs; [
            git
            gnumake
            # add more packages here
          ];

          # Environment variables
          MY_VAR = "value";

          # Runs on entering the shell
          shellHook = ''
            echo "Entered dev shell on ${system}"
          '';
        };
      });
}
