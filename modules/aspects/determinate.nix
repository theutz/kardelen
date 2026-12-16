{inputs, ...}: {
  den.aspects.determinate = {
    darwin = {
      imports = [
        inputs.determinate.darwinModules.default
      ];

      determinateNix = {
        enable = true;
        customSettings = {
          extra-experimental-features = ["pipe-operators"];
        };
      };

      nix.enable = false; # using determinate nix
    };
  };
}
