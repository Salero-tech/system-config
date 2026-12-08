{
  description = "Python Entwicklungsumgebung";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};

        # Python-Version auswählen
        python = pkgs.python313;

        # Python-Pakete definieren
        pythonPakete = python.withPackages (ps: with ps; [
          # Paketmanager & Tools
          pip
          virtualenv

          # Entwicklungswerkzeuge
          black          # Code-Formatter
          ruff           # Linter (schnell!)
          mypy           # Typ-Überprüfung
          pytest         # Tests
          pytest-cov     # Test-Coverage

          # Jupyter (optional – auskommentieren falls nicht benötigt)
          jupyter
          ipython
          ipykernel
          nbformat      # Notebook-Format
          nbconvert     # Notebooks exportieren (PDF, HTML, ...)

          # biblotheken
          numpy
          matplotlib
          sympy
          scipy
        ]);
      in
      {
        devShells.default = pkgs.mkShell {
          name = "python-dev";

          packages = [
            pythonPakete

            # System-Tools
            pkgs.git
            pkgs.just          # Task-Runner (wie make, aber besser)
            pkgs.httpie         # HTTP-Client für Tests
          ];

          # Umgebungsvariablen
          env = {
            PYTHONPATH = "./src";
          };

          shellHook = ''
            echo "🐍 Python-Umgebung geladen: $(python --version)"
          '';
        };
      }
    );
}