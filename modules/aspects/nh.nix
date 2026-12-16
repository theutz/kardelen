{
  den.aspects.nh = {
    os = {pkgs, ...}: {
      environment.systemPackages = [pkgs.nh];
    };
  };
}
