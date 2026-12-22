{den, ...}: {
  den.aspects.btop = {
    includes = [den.aspects.mutable-config];
    homeManager = {pkgs, ...}: {
      home.packages = [pkgs.btop];

      # btop rewrites btop.conf from its options menu, so only these keys are
      # pinned; everything else stays as set in btop.
      mutableConfig."btop/btop.conf" = {
        format = "btop";
        settings = {
          # Built-in theme using the terminal's 16 colors, so btop follows the
          # terminal's Rosé Pine / Dawn with macOS appearance.
          color_theme = "TTY";
          vim_keys = true;
        };
      };
    };
  };
}
