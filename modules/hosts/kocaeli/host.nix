{inputs, ...}: {
  flake.darwinConfigurations.kocaeli = inputs.nix-darwin.lib.darwinSystem {
    modules = [
      (inputs.import-tree ./_modules)
    ];
    specialArgs = {inherit inputs;};
  };
}
