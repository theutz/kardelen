{inputs, ...}: {
  imports = [
    inputs.determinate.darwinModules.default
  ];
  determinateNix.enable = true;
  nix.enable = false; # using determinate nix
}
