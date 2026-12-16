{rose-pine, ...}: let
  rp = rose-pine "main" "argb";
in {
  den.aspects.jankyborders = {
    homeManager = {
      services.jankyborders = {
        enable = true;
        settings = {
          style = "round";
          width = 8.0;
          hidipi = "on";
          active_color = rp "gold" "cc";
          inactive_color = rp "text" "88";
        };
      };
    };
  };
}
