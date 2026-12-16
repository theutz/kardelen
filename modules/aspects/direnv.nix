{
  den.aspects.direnv = {
    homeManager = {
      programs.direnv = {
        enable = true;
        config = {
          log_format = "-";
          log_filter = "^$";
        };

        enableGitIntegration = true;

        nix-direnv.enable = true;

        mise.enable = false;
      };
    };
  };
}
