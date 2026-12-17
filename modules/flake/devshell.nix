{
  den,
  lib,
  ...
}: let
  inherit (den.lib.policy) resolve route;
in {
  # Any aspect used by a host or home can add to the default dev shell:
  #
  #   den.aspects.foo.devShell = {pkgs, ...}: {packages = [pkgs.foo];};
  den.classes.devShell.description = "Default dev shell";

  den.policies.devShell-to-flake-parts = _: [
    (route {
      fromClass = "devShell";
      intoClass = "flake-parts";
      path = ["devShell"];
      adaptArgs = {config, ...}: config.allModuleArgs;
    })
  ];

  # Read flake-parts classes from hosts, homes and their includes.
  den.policies.flake-parts-to-entities = _: let
    all = lib.concatMap lib.attrValues;
  in
    map (host: resolve.to "host" {inherit host;}) (all (lib.attrValues den.hosts))
    ++ map (home: resolve.to "home" {inherit home;}) (all (lib.attrValues den.homes));

  den.schema.flake-parts = {
    includes = [
      den.policies.devShell-to-flake-parts
      den.policies.flake-parts-to-entities
    ];

    # These read `perSystem`, which is what this scope defines: infinite
    # recursion. flake-parts classes get both args from `perSystem` anyway.
    excludes = [
      den.batteries.self'
      den.batteries.inputs'
    ];
  };

  perSystem = {
    config,
    pkgs,
    self',
    ...
  }: {
    options.devShell.packages = lib.mkOption {
      type = lib.types.listOf lib.types.package;
      default = [];
      description = "Packages to add to the default dev shell.";
    };

    config.devShells.default = (den.lib.nh.denShell {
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
        ++ lib.unique config.devShell.packages;
    });
  };
}
