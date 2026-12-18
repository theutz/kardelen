{
  den.aspects.jujutsu = {
    homeManager = {
      programs.jujutsu = {
        enable = true;
        settings = {
          aliases = {
            ba = ["bookmark" "advance" "--to" "@-"];
            bs = ["bookmark" "set"];
            cfg = ["config" "edit" "--user"];
            cm = ["commit" "--message"];
            dm = ["describe" "--message"];
            gf = ["git" "fetch"];
            gp = ["git" "push"];
            l = ["log"];
            nm = ["new" "--message"];
            s = ["status"];
            w = ["workspace"];
            wls = ["workspace" "list"];
          };
          merge-tools = {
            diffconflicts = {
              merge-args = ["-c" "let g:jj_diffconflicts_marker_length=$marker_length" "-c" "JJDiffConflicts!" "$output" "$base" "$left" "$right"];
              merge-tool-edits-conflict-markers = true;
              program = "nvim";
            };
          };
          signing = {
            backend = "ssh";
            key = "~/.ssh/id_ed25519";
          };
          ui = {default-command = "log";};
          user = {
            email = "michael@theutz.com";
            name = "Michael Utz";
          };
        };
      };

      home.shellAliases.j = "jjui";

      programs.jjui = {
        enable = true;
        settings = {
          preview = {
            show_at_bottom = false;
            show_at_start = false;
          };
          ui = {
            theme = {
              dark = "rose-pine";
              light = "rose-pine-dawn";
            };
          };
        };
      };
    };
  };
}
