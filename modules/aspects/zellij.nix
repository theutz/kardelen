{
  lib,
  inputs,
  ...
}: {
  den.aspects.zellij = {
    homeManager = {
      pkgs,
      config,
      inputs',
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

      # App launcher for the pane that was focused when the key was pressed.
      # Zellij passes that pane's id to `Run` as ZELLIJ_ORIGIN_PANE_ID; its
      # cwd comes from list-panes (via OSC 7).
      #   za          fuzzy-pick an app
      #   za jjui     jjui for the pane's jj repo
      #   za tuxedo   the pane dir's todo.txt, else the main list in ~/todo
      #   za spotify  spotify_player
      za =
        pkgs.writers.writeNuBin "za" {
          makeWrapperArgs = [
            "--prefix"
            "PATH"
            ":"
            (lib.makeBinPath [
              config.programs.zellij.package
              config.programs.jujutsu.package
              config.programs.jjui.package
              inputs'.tuxedo.packages.default
              config.programs.spotify-player.package
            ])
          ];
        } ''
          def origin-dir [] {
            let origin = ($env.ZELLIJ_ORIGIN_PANE_ID? | default "" | str replace -r '^terminal_' "")
            try {
              zellij action list-panes --all --json
              | from json
              | where {|p| not $p.is_plugin and ($p.id | into string) == $origin }
              | get 0.command_state.cwd.path
            } catch { $env.PWD }
          }

          def "main jjui" [] {
            let dir = origin-dir
            cd $dir
            if (^jj root | complete).exit_code != 0 {
              print $"Not a jj repo: ($dir)"
              input "Press enter to close"
              exit 1
            }
            exec jjui
          }

          def "main tuxedo" [] {
            cd (origin-dir)
            if not ("todo.txt" | path exists) {
              $env.TODO_DIR = ($env.HOME | path join "todo")
            }
            exec tuxedo
          }

          def "main spotify" [] {
            exec spotify_player
          }

          def main [] {
            let apps = ["jjui" "tuxedo" "spotify"]
            let pick = try { $apps | input list --fuzzy "App:" } catch { null }
            match $pick {
              "jjui" => { main jjui }
              "tuxedo" => { main tuxedo }
              "spotify" => { main spotify }
              _ => { exit 0 }
            }
          }
        '';
    in {
      home.packages = [zs za];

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

          # Alt m, a -> app launcher (jjui, tuxedo) for the focused pane, floating.
          keybinds.normal."bind \"a\"" = {
            Run = {
              _args = [(lib.getExe za)];
              floating = true;
              close_on_exit = true;
              name = "apps";
              width = "90%";
              height = "90%";
              x = "5%";
              y = "5%";
            };
            SwitchToMode._args = ["Locked"];
          };

          # Alt m, j -> jjui for the focused pane's repo, floating.
          keybinds.normal."bind \"j\"" = {
            Run = {
              _args = [(lib.getExe za) "jjui"];
              floating = true;
              close_on_exit = true;
              name = "jjui";
              width = "90%";
              height = "90%";
              x = "5%";
              y = "5%";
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
