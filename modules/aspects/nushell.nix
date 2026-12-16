{
  den.aspects.nushell = {
    homeManager = {pkgs, ...}: {
      programs.nushell = {
        enable = true;
        plugins = with pkgs.nushellPlugins; [formats];
        settings = {
          show_banner = false;
          edit_mode = "vi";
        };
      };
    };
  };
}
