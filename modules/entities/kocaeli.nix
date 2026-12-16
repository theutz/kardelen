{
  den,
  inputs,
  config,
  withSystem,
  ...
}: let
  module = {
    pkgs,
    self',
    ...
  }: {
    imports = [
      inputs.determinate.darwinModules.default
    ];

    nixpkgs.hostPlatform.system = "aarch64-darwin";

    security.pam.services = {
      sudo_local = {
        enable = true;
        touchIdAuth = true;
        watchIdAuth = true;
        reattach = true;
      };
    };

    determinateNix = {
      enable = true;
      customSettings = {
        extra-experimental-features = ["pipe-operators"];
      };
    };

    nix.enable = false; # using determinate nix

    homebrew = {
      enable = true;
    };

    environment = {
      systemPackages = with pkgs; [
        zellij
        self'.packages.kalem
      ];

      shells = [
        pkgs.bashInteractive
        pkgs.zsh
      ];
    };
  };
in {
  den.hosts.kocaeli = {
    includes = [
      den.batteries.define-user
      den.batteries.flake-scope
      den.batteries.hostname
      den.batteries.self'
      den.batteries.inputs'
      den.aspects.nh
    ];

    users.theutz = {
      classes = ["user"];
      includes = [den.batteries.primary-user];
    };

    system = "aarch64-darwin";

    aspect = {
      darwin = {
        imports = [module];
      };
    };
  };
}
