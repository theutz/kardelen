{inputs, ...}: {
  imports = [inputs.pkgs-by-name.flakeModule];

  perSystem = {
    system,
    config,
    ...
  }: {
    _module.args.pkgs = import inputs.nixpkgs {
      inherit system;
      overlays = [
        (final: prev: {local = config.packages;})
      ];
    };
    pkgsDirectory = ../../packages;
  };
}
