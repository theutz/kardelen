{
  den.aspects.git = {
    os = {pkgs, ...}: {
      environment.systemPackages = [
        pkgs.gitFull
      ];
    };
  };
}
