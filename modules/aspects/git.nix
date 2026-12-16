{
  den.aspects.git = {
    os = {pkgs, ...}: {
      environment.systemPackages = [
        pkgs.gitFull
      ];
    };

    homeManager = {
      programs.git = {
        enable = true;
      };
    };
  };
}
