{
  den.aspects.gh = {
    homeManager = {pkgs, ...}: {
      programs.gh = {
        enable = true;
        settings.git_protocol = "ssh";
        extensions = [pkgs.gh-stack];
      };
    };
  };
}
