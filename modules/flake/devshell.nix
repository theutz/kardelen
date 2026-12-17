{
  den,
  lib,
  ...
}: {
  # Any aspect used by a host or home can add to the default dev shell:
  #
  #   den.aspects.foo.devShell = {pkgs, ...}: {packages = [pkgs.foo];};
  den.classes.devShell.description = "Default dev shell";

  perSystem = {
    inputs',
    pkgs,
    self',
    system,
    ...
  }: let
    collect = kind: entities:
      entities.${system} or {}
      |> lib.attrValues
      |> map (entity:
        den.lib.aspects.resolveImports "devShell"
        (den.lib.resolveEntity kind {${kind} = entity;}));

    # Evaluated here, not routed into `perSystem`: resolving a host needs
    # `self'` and `inputs'`, so `perSystem` can't import the result.
    devShell =
      (lib.evalModules {
        specialArgs = {inherit inputs' pkgs self';};
        modules =
          [
            {
              options.packages = lib.mkOption {
                type = lib.types.listOf lib.types.package;
                default = [];
                description = "Packages to add to the default dev shell.";
              };
            }
          ]
          ++ collect "host" den.hosts
          ++ collect "home" den.homes;
      })
      .config;
  in {
    devShells.default = (den.lib.nh.denShell {
        fromFlake = true;
        defaultAction = "switch";
        defaultArgs = ["--ask"];
      }
      pkgs).overrideAttrs (_final: prev: {
      NH_FLAKE = ".";
      buildInputs =
        prev.buildInputs
        ++ (with pkgs; [
          rom
          watchexec
          flake-edit
          jujutsu
          jjui
          self'.packages.kalem
        ])
        # A host and a home can share an aspect, which adds its packages twice.
        ++ lib.unique devShell.packages;
    });
  };
}
