{
  den.aspects.ghostty = {
    homeManager = {pkgs, ...}: {
      programs.ghostty = {
        enable = true;
        package = pkgs.ghostty-bin;
      };
    };
  };
}
