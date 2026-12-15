{inputs, ...}: {
  imports = [
    inputs.nix-darwin.flakeModules.default
  ];
}
