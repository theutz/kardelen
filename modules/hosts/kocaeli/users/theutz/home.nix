{
  inputs,
  withSystem,
  ...
}: {
  flake.homeConfigurations."theutz@kocaeli" = withSystem "aarch64-darwin" ({pkgs, ...}:
    inputs.home-manager.lib.homeManagerConfiguration {
      inherit pkgs;
      modules = [
        (
          {config, ...}: {
            home.username = "theutz";
            home.homeDirectory = "/Users/${config.home.username}";
            home.stateVersion = "26.11";
          }
        )
        (inputs.import-tree ./_modules)
      ];
    });
}
