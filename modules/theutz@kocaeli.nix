{
  inputs,
  withSystem,
  ...
}: let
  theutz = rec {
    username = "theutz";
    homeDirectory = "/Users/${username}";
  };

  module = {
    config,
    pkgs,
    ...
  }: {
    imports = [inputs.nix-index-database.homeModules.default];

    programs.nix-index-database = {
      comma.enable = true;
    };

    home =
      theutz
      // {
        stateVersion = "26.11";
      };

    xdg.enable = true;

    programs.bash.enable = true;

    programs.fish.enable = true;

    programs.nushell = {
      enable = true;
      settings = {
        show_banner = false;
        edit_mode = "vi";
      };
    };

    programs.ghostty = {
      enable = true;
      package = pkgs.ghostty-bin;
    };

    programs.zsh.enable = true;

    programs.direnv = {
      enable = true;
      config = {
        log_format = "-";
        log_filter = "^$";
      };

      enableGitIntegration = true;

      nix-direnv.enable = true;

      mise.enable = false;
    };

    programs.yazi.enable = true;
  };
in {
  flake = {
    darwinModules."theutz@kocaeli" = {
      users.users.theutz = {
        home = theutz.homeDirectory;
        name = theutz.username;
      };
    };

    homeConfigurations."theutz@kocaeli" = withSystem "aarch64-darwin" ({pkgs, ...}:
      inputs.home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        modules = [module];
      });
  };
}
