{
  den.aspects.python = {
    # Global default python3; projects bring their own via uv, mise or
    # devshells.
    homeManager = {pkgs, ...}: {
      home.packages = [pkgs.python315];
    };
  };
}
