{
  inputs,
  config,
  withSystem,
  ...
}: let
  module = {pkgs, ...}: {
    imports = [
      config.flake.darwinModules."theutz@kocaeli"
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
        nh
        zellij
        pkgs.local.kalem
      ];

      shells = [
        pkgs.bashInteractive
        pkgs.zsh
      ];
    };
    system = {
      primaryUser = "theutz";
      stateVersion = 7;
    };
  };
in {
  flake.darwinConfigurations.kocaeli = withSystem "aarch64-darwin" ({pkgs, ...}:
    inputs.nix-darwin.lib.darwinSystem {
      modules = [module];
      specialArgs = {inherit inputs pkgs;};
    });
}
