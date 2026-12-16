{lib, ...}: {
  den.aspects.neovim = {
    homeManager = {self', ...}: {
      home.packages = [self'.packages.kalem];

      home.sessionVariables = let
        EDITOR = lib.getExe self'.packages.kalem;
      in {
        inherit EDITOR;
        VISUAL = EDITOR;
      };
    };
  };
}
