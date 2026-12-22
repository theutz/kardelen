{
  lib,
  inputs,
  ...
}: {
  den.aspects.zellij = {
    homeManager = {
      pkgs,
      config,
      ...
    }: let
      # Plain fuzzy session switcher. Uses the CLI instead of the
      # session-manager plugin, so it never opens the inbox or previews
      # panes, and switching doesn't mark attention items as seen.
      zs =
        pkgs.writers.writeNuBin "zs" {
          makeWrapperArgs = [
            "--prefix"
            "PATH"
            ":"
            (lib.makeBinPath [config.programs.zellij.package])
          ];
        } ''
          let current = ($env.ZELLIJ_SESSION_NAME? | default "")
          let sessions = (
            zellij list-sessions --short --no-formatting
            | lines
            | where {|s| $s != "" and $s != $current }
          )

          if ($sessions | is-empty) {
            print "No other sessions"
            exit 0
          }

          let pick = try { $sessions | input list --fuzzy "Session:" } catch { null }
          if $pick == null { exit 0 }

          if ($env.ZELLIJ? | is-not-empty) {
            zellij action switch-session $pick
          } else {
            zellij attach $pick
          }
        '';
    in {
      home.packages = [zs];

      home.shellAliases = {
        zj = "zellij";
      };

      programs.zellij = {
        enable = true;

        settings = {
          theme = "rose-pine";
          theme_dark = "rose-pine";
          theme_light = "rose-pine-dawn";
          keybinds._props.preset = "unlock-first";
          keybinds._props.unlock = "Alt m";

          # Alt m, o, s -> fuzzy session switcher (w = session manager, i = inbox).
          # Quoted attr name because the KDL generator can't repeat `bind` nodes.
          keybinds.session."bind \"s\"" = {
            Run = {
              _args = [(lib.getExe zs)];
              floating = true;
              close_on_exit = true;
            };
            SwitchToMode._args = ["Locked"];
          };

          terminal = {
            font = "BlexMono Nerd Font Mono";
            font_size = 16;
            line_height = 1.1;
          };
          ui.pane_frames.rounded_corners = true;
          default_shell = lib.getExe pkgs.nushell;
        };

        themes =
          ["rose-pine" "rose-pine-dawn"]
          |> map (name:
            lib.nameValuePair name (
              (inputs.rose-pine-zellij.outPath
                + "/dist/${name}.kdl")
              |> builtins.readFile
            ))
          |> lib.listToAttrs;
      };
    };
  };
}
