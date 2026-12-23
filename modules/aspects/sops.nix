{inputs, ...}: {
  den.aspects.sops = {
    homeManager = {
      pkgs,
      config,
      ...
    }: {
      imports = [inputs.sops-nix.homeManagerModules.sops];

      home.packages = [pkgs.sops];

      # On macOS sops only finds the age key under $XDG_CONFIG_HOME when that
      # variable is set; otherwise it looks in ~/Library/Application Support.
      # Pin the key so sops works from any environment (same key as sops-nix).
      home.sessionVariables.SOPS_AGE_KEY_FILE = config.sops.age.keyFile;

      sops.age.keyFile = "${config.xdg.configHome}/sops/age/keys.txt";
    };
  };
}
