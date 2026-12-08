{...}: {
  flake.modules.homeManager.dev-fileview = {pkgs, ...}: let
    fileview = pkgs.rustPlatform.buildRustPackage rec {
      pname = "fileview";
      version = "3.1.2";

      src = pkgs.fetchFromGitHub {
        owner = "Hiro-Chiba";
        repo = "fileview";
        rev = "v${version}";
        hash = "sha256-odH38HjPyAoEN4OTR+4gtyaE67MAZXtaA57evgTZVAU=";
      };

      cargoHash = "sha256-hoJQoJaWKdPgaLBIb60L5F3HUv7XDH25XaE5RdtEETs=";

      doCheck = false; # skip the upstream test suite

      meta = {
        description = "Keyboard-driven TUI file browser with previews and git";
        homepage = "https://github.com/Hiro-Chiba/fileview";
        license = pkgs.lib.licenses.mit;
        mainProgram = "fv";
      };
    };
  in {
    home.packages = [fileview];

    home.file.".config/fileview" = {
      source = ../../../fileview;
      recursive = true;
    };
  };
}
