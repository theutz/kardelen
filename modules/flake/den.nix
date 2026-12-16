{inputs, ...}: {
  imports = [inputs.den.flakeModule];

  den.default = {
    homeManager = {
      home.stateVersion = "26.11";
    };

    darwin = {
      system.stateVersion = 7;
    };
  };
}
