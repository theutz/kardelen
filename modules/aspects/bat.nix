{
  den.aspects.bat = {
    homeManager = {pkgs, ...}: {
      programs.bat.enable = true;
      programs.bat.extraPackages = with pkgs.bat-extras; [batdiff batman batgrep batwatch];
    };
  };
}
