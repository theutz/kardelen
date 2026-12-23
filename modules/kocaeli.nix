{den, ...}: {
  den.hosts.kocaeli = {
    includes = [
      den.batteries.define-user
      den.batteries.flake-scope
      den.batteries.hostname
      den.batteries.self'
      den.batteries.inputs'

      den.aspects.nh
      den.aspects.homebrew
      den.aspects.git
      den.aspects.determinate
      den.aspects.sudo
      den.aspects.zsh
      den.aspects.bash
      den.aspects.ghostty
      den.aspects.finicky
      den.aspects.onepassword
    ];

    users.theutz = {
      classes = ["user"];
      includes = [den.batteries.primary-user];
    };

    system = "aarch64-darwin";
  };

  den.aspects.kocaeli = {
    darwin = {pkgs, ...}: {
      environment.shells = [
        pkgs.bashInteractive
        pkgs.zsh
      ];
    };
  };
}
