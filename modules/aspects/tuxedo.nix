{den, ...}: {
  den.aspects.tuxedo = {
    includes = [den.aspects.mutable-config];

    homeManager = {inputs', ...}: {
      home.packages = [inputs'.tuxedo.packages.default];

      # tuxedo saves TUI choices (T theme, D density, sort, panes) to its
      # config, so it stays app-owned; only these keys are pinned. `theme` is
      # left free so `T` keeps cycling.
      mutableConfig."tuxedo/config.toml".settings = {
        density = "cozy";
        sort = "priority";
        show_left = false;
        show_right = true;
        show_line_num = true;
        show_status_bar = true;
        show_done = false;
        show_future = false;
      };
    };
  };
}
