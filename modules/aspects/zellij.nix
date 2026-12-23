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
      # Fuzzy session switcher showing each session's state and activity. Uses
      # the CLI instead of the session-manager plugin, so it never opens the
      # inbox or previews panes, and switching doesn't mark attention items as
      # seen.
      zs =
        pkgs.writers.writeNuBin "zs" {
          makeWrapperArgs = [
            "--prefix"
            "PATH"
            ":"
            (lib.makeBinPath [config.programs.zellij.package])
          ];
        } ''
          # One `zellij ls` line looks like:
          #   name [Created 2days 4h 11m 38s ago] (EXITED - attach to resurrect)
          # Live sessions have no note but keep the space before it. This
          # session's note is "(current)", and it is dropped.
          def parse-sessions []: list<string> -> table {
            $in
            | parse --regex '^(?<session>.+) \[Created (?<age>.+?) ago\] ?(?:\((?<note>.*)\))?$'
            | where {|s| $s.note != "current" }
            | each {|s| {
                session: $s.session
                state: (if ($s.note | default "" | str starts-with "EXITED") { "exited" } else { "live" })
                created: ($s.age | split row " " | first 2 | str join " ")
              } }
          }

          # Seconds since last use, as "just now", "5m", "3h" or "2d 4h".
          def format-age [secs: int]: nothing -> string {
            let days = $secs // 86400
            let hours = $secs mod 86400 // 3600
            if $secs < 60 {
              "just now"
            } else if $secs < 3600 {
              $"($secs // 60)m"
            } else if $days == 0 {
              $"($hours)h"
            } else if $hours == 0 {
              $"($days)d"
            } else {
              $"($days)d ($hours)h"
            }
          }

          # Most recently used first, with `active` in place of `created`.
          # Sessions missing from the index go last.
          def by-activity [used: table, now: datetime]: table -> table {
            let now_secs = ($now | into int) // 1_000_000_000
            $in
            | each {|s|
                let at = $used | where name == $s.session | get 0?.last_used_at
                {
                  session: $s.session
                  state: $s.state
                  active: (if $at == null { "-" } else { format-age ($now_secs - $at) })
                  key: (0 - ($at | default 0))
                }
              }
            | sort-by key
            | reject key
          }

          # Zellij notes when each session last got input in an index that
          # `zellij ls` doesn't show. It is internal to Zellij, so if it is
          # missing or has changed, keep the list as it was.
          def order-sessions [index: string]: table -> table {
            let sessions = $in
            try {
              let used = open $index | query db "SELECT name, last_used_at FROM sessions"
              if ($used | is-empty) { $sessions } else { $sessions | by-activity $used (date now) }
            } catch { $sessions }
          }

          # `tui search --fuzzy` filters but keeps list order, so rank here:
          # names starting with the query, then containing it, then the rest.
          def rank-sessions [query: string]: table -> table {
            let sessions = $in
            let q = $query | str lowercase
            if $q == "" { return $sessions }
            let names = $sessions | insert key {|s| $s.session | str lowercase }
            let starts = $names | where {|s| $s.key | str starts-with $q }
            let rest = $names | where {|s| not ($s.key | str starts-with $q) }
            let contains = $rest | where {|s| $s.key | str contains $q }
            let others = $rest | where {|s| not ($s.key | str contains $q) }
            [...$starts ...$contains ...$others] | reject key
          }

          # The name to switch to, or null. Enter in the search box ranks again,
          # in case it was pressed before the last refresh.
          def picked-session [sessions: table, res: record]: nothing -> any {
            # Enter with no match submits a null selection.
            let pick = $res.selected?.session?
            if $res.action != "submit" or $pick == null { return null }
            if $res.focused? != "search" { return $pick }
            let query = $res.values.search
            let best = $sessions | rank-sessions $query | first | get session
            if ($best | str lowercase | str contains ($query | str lowercase)) { $best } else { $pick }
          }

          # Type + Enter picks the top match. Arrows don't reach the table
          # while the search box has focus; Tab moves there.
          def picker []: table -> any {
            $in
            | tui search --id search --fuzzy --columns [session] --focus
            | tui table --id sessions --title sessions
          }

          def main [] {
            # Zellij exits 1 when there are no sessions at all.
            let ls = zellij list-sessions --no-formatting --reverse | complete
            let sessions = if $ls.exit_code == 0 { $ls.stdout | lines | parse-sessions } else { [] }
            let index = "~/Library/Caches/org.Zellij-Contributors.Zellij/contract_version_1/session_index.sqlite"
            let sessions = $sessions | order-sessions ($index | path expand)

            if ($sessions | is-empty) {
              print "No other sessions"
              exit 0
            }

            let res = try {
              $sessions | picker | tui run --refresh 100ms {|state|
                # Leave the rows alone once the table has focus.
                if $state.focused == "search" { $sessions | rank-sessions $state.values.search }
              }
            } catch { {action: quit} }
            let pick = picked-session $sessions $res
            if $pick == null { exit 0 }

            if ($env.ZELLIJ? | is-not-empty) {
              zellij action switch-session $pick
            } else {
              zellij attach $pick
            }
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
