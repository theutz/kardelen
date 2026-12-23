{
  den,
  rose-pine,
  ...
}: {
  den.aspects.tuxedo = {
    includes = [den.aspects.mutable-config];

    homeManager = {
      config,
      inputs',
      pkgs,
      lib,
      ...
    }: let
      # Rosé Pine for tuxedo's `T` picker. One role mapping for every variant;
      # on Dawn, gold and rose sit at ~2:1 on the light base, so they are
      # darkened (same hue) to >=4.5:1. Gold matches tuicr's Dawn strings.
      dawnFixes = {
        gold = "#945c0f";
        rose = "#9d5f5c";
      };

      mkTheme = {
        variant,
        name,
      }: let
        c =
          rose-pine.${variant}.hex
          // lib.optionalAttrs (variant == "dawn") dawnFixes;
        # tuicr's focused-border pick: iris on dark, pine on Dawn.
        accent =
          if variant == "dawn"
          then c.pine
          else c.iris;
      in
        (pkgs.formats.toml {}).generate "tuxedo-rose-pine-${variant}.toml" {
          inherit name accent;

          bg = c.base;
          panel = c.surface;
          border = c.muted;

          fg = c.text;
          dim = c.subtle;

          cursor = c.highlight_med;
          selected = c.highlight_high;
          selection = c.highlight_high;

          statusbar = c.surface;
          status_fg = c.subtle;
          mode_fg = c.base;
          mode_bg = accent;

          pri_a = c.love;
          pri_b = c.gold;
          pri_c = c.foam;
          pri_d = c.iris;
          pri_other = c.subtle;

          project = c.foam;
          context = c.rose;

          due = c.gold;
          today = c.love;
          overdue = "${c.love} bold";
          done = c.muted;
          matched = c.gold;
        };

      themes = {
        main = "Rosé Pine";
        moon = "Rosé Pine Moon";
        dawn = "Rosé Pine Dawn";
      };
    in {
      home.packages = [inputs'.tuxedo.packages.default];

      # The main list everywhere (CLI, Claude's tuxedo-cli skill, the TUI),
      # unless a directory has its own todo.txt, which tuxedo prefers.
      home.sessionVariables.TODO_DIR = "${config.home.homeDirectory}/todo";

      xdg.configFile =
        lib.mapAttrs' (variant: name: {
          name = "tuxedo/themes/${
            if variant == "main"
            then "rose-pine"
            else "rose-pine-${variant}"
          }.toml";
          value.source = mkTheme {inherit variant name;};
        })
        themes;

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
