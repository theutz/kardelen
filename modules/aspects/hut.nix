{
  den.aspects.hut = {
    homeManager = {
      pkgs,
      lib,
      config,
      ...
    }: let
      inherit (pkgs.stdenv.hostPlatform) isDarwin;
      # The token never lands in the store: hut runs `access-token-cmd` and
      # reads the first line it prints.
      text = ''
        instance "sourcehut" {
        	origin "sr.ht"
        	access-token-cmd cat ${config.sops.secrets."hut/access-token".path}
        }
      '';
    in {
      home.packages = [pkgs.hut];

      # Edit with `sops secrets/hut.json`: {"access-token": "<token>"}.
      sops.secrets."hut/access-token" = {
        sopsFile = ../../secrets/hut.json;
        format = "json";
        key = "access-token";
      };

      # hut reads ~/Library/Application Support/hut/config on darwin and
      # $XDG_CONFIG_HOME/hut/config elsewhere.
      home.file."Library/Application Support/hut/config" = lib.mkIf isDarwin {inherit text;};
      xdg.configFile."hut/config" = lib.mkIf (!isDarwin) {inherit text;};
    };
  };
}
