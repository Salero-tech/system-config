# Imports flake-parts.flakeModules.modules which provides the `flake.modules` option
# This allows storing lower-level modules as option values using deferredModule type
{ inputs, ... }:
{
  imports = [
    # https://flake.parts/options/flake-parts-modules.html
    inputs.flake-parts.flakeModules.modules
  ];
}
