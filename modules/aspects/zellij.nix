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
      #   za          pick an app with one key (j/t/s)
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

          # One keypress launches: `tui bind` submits straight from the key,
          # no Enter. Arrows + Enter still work on the table; q/Esc quits.
          # The picker pane is small, so the app gets its own big floating
          # pane in the origin pane's dir, and the picker exits.
          def main [] {
            let apps = [[key app]; [j jjui] [t tuxedo] [s spotify]]
            let picker = $apps | reduce --fold ($apps | tui table) {|a, t|
              let app = $a.app
              $t | tui bind $a.key {|| {action: submit, selected: $app} }
            }
            let res = try { $picker | tui run } catch { {action: quit} }
            if $res.action != "submit" { exit 0 }
            let app = match ($res.selected | describe) {
              "string" => $res.selected
              _ => $res.selected.app?
            }
            if $app not-in $apps.app { exit 0 }
            (zellij run --floating --close-on-exit --name $app
              --width 90% --height 90% --x 5% --y 5%
              --cwd (origin-dir) -- ($env.CURRENT_FILE | path dirname | path join za) $app)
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

          # Alt m, o, t -> flip light/dark. A session switched to after the OS
          # appearance changed can keep the old theme (zellij#5945).
          # Shadows the preset's jump to Tab mode; Alt m, t still gets there.
          keybinds.session."bind \"t\"" = {
            ToggleTheme = {};
            SwitchToMode._args = ["Locked"];
          };

          # Alt m, a -> small floating app picker (j/t/s) for the focused pane.
          keybinds.normal."bind \"a\"" = {
            Run = {
              _args = [(lib.getExe za)];
              floating = true;
              close_on_exit = true;
              name = "apps";
              # Just big enough for the 3-row picker table; the app it
              # launches opens in its own 90% pane. No x/y: Zellij centers it.
              width = 24;
              height = 8;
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
