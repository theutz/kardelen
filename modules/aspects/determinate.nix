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
          extra-substituters = ["https://cache.numtide.com"];
          extra-trusted-public-keys = ["niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="];
          # See https://docs.determinate.systems/troubleshooting/native-linux-builder/#hash-mismatches
          use-case-hack = false; # make sure that DetSys nix is installed with a case-sensitive store.
        };
      };

      nix.enable = false; # using determinate nix
    };
  };
}
