{
  inputs,
  den,
  ...
}: {
  imports = [inputs.den.flakeModule];

  den.default = {
    homeManager = {
      xdg.enable = true;
      home.stateVersion = "26.11";
    };

    darwin = {
      system.stateVersion = 7;
    };

    nixos = {
      system.stateVersion = "26.11";
    };
  };

  perSystem = {pkgs, ...}: {
    packages =
      den.lib.nh.denPackages {
        fromFlake = true;
        defaultAction = "switch";
      }
      pkgs;
  };
}
