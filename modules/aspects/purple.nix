{
  den.aspects.purple = {
    homeManager = {inputs', ...}: {
      home.packages = [inputs'.purple.packages.default];
    };
  };
}
