{inputs, ...}: {
  den.aspects.sops = {
    devShell = {pkgs, ...}: {
      packages = [pkgs.sops];
    };

    homeManager = {config, ...}: {
      imports = [inputs.sops-nix.homeManagerModules.sops];

      sops.age.keyFile = "${config.xdg.configHome}/sops/age/keys.txt";
    };
  };
}
