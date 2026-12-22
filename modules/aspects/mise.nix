{
  den.aspects.mise = {
    homeManager = {config, ...}: {
      programs.mise = {
        enable = true;

        # direnv owns per-directory environments (flake projects need
        # `use flake`). mise is never activated in shells: mise docs call
        # running both hooks side by side unsupported. Run it on demand with
        # `mise x -- <cmd>` or `mise run <task>`.
        enableBashIntegration = false;
        enableFishIntegration = false;
        enableNushellIntegration = false;
        enableZshIntegration = false;

        # `mise use --global` keeps working: the HM fragment (empty for now)
        # goes to conf.d and config.toml stays mutable.
        mutableSettings = true;
      };

      # Bridge while repos migrate off mise: `.envrc` files can still call
      # `use mise`. Deprecated upstream (warns on each load) and removed in
      # mise 2027.10.4; drop this once no repo needs it.
      programs.direnv.mise = {
        enable = true;
        inherit (config.programs.mise) package;
      };
    };
  };
}
