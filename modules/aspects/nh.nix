{
  den.aspects.nh = {
    os = {pkgs, ...}: {
      environment.systemPackages = [pkgs.nh];
    };

    homeManager = {config, ...}: {
      # Lets `nh home switch` and friends run from any directory. This repo's
      # devshell overrides it with ".", so jj workspaces build themselves.
      home.sessionVariables.NH_FLAKE = "${config.home.homeDirectory}/kardelen";
    };
  };
}
