{
  den.aspects.node = {
    homeManager = {
      pkgs,
      config,
      ...
    }: let
      # `npm install -g` target; the Nix store is read-only.
      npmPrefix = "${config.xdg.dataHome}/npm";
    in {
      programs.npm = {
        enable = true;
        # Current release line, matching what brew installed.
        package = pkgs.nodejs_latest;
        # Non-empty settings make home-manager write its own npmrc and point
        # NPM_CONFIG_USERCONFIG at it, hiding ~/.npmrc (which holds the
        # registry auth token). Keep ~/.npmrc as the user config instead.
        settings = {};
      };

      home.sessionVariables.NPM_CONFIG_PREFIX = npmPrefix;
      home.sessionPath = ["${npmPrefix}/bin"];
    };
  };
}
