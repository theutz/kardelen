{
  den.aspects.ruby = {
    homeManager = {
      pkgs,
      config,
      ...
    }: let
      gemHome = "${config.xdg.dataHome}/gem";
    in {
      home.packages = [pkgs.ruby_4_0];

      # The Nix store is read-only, so `gem install` needs a user GEM_HOME.
      home.sessionVariables.GEM_HOME = gemHome;
      home.sessionPath = ["${gemHome}/bin"];
    };
  };
}
