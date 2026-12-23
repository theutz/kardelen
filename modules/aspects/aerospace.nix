{
  den.aspects.aerospace = {
    homeManager = {
      pkgs,
      lib,
      ...
    }: {
      programs.aerospace = {
        enable = true;

        launchd = {
          enable = true;
          keepAlive = true;
        };

        settings = let
          __functor = self: fn: self |> lib.flip lib.removeAttrs ["__functor"] |> lib.mapAttrs' fn;

          hjkl = {
            inherit __functor;
            h = "left";
            j = "down";
            k = "up";
            l = "right";
          };

          wasd = {
            inherit __functor;
            w = "up";
            a = "left";
            s = "down";
            d = "right";
          };

          inherit (import ./_window-actions.nix) directions actions;

          # Command for each thumb action, by direction.
          windowCommands = {
            move = {
              left = ["move left --boundaries all-monitors-outer-frame --boundaries-action create-implicit-container"];
              down = ["move down --boundaries all-monitors-outer-frame --boundaries-action fail || move-node-to-workspace --focus-follows-window next"];
              up = ["move up --boundaries all-monitors-outer-frame --boundaries-action fail || move-node-to-workspace --focus-follows-window prev"];
              right = ["move right --boundaries all-monitors-outer-frame --boundaries-action create-implicit-container"];
            };
            swap = lib.genAttrs (lib.attrValues directions) (dir: "swap ${dir}");
            join = lib.genAttrs (lib.attrValues directions) (dir: "join-with ${dir}");
          };

          persistent-workspaces =
            lib.range 1 9
            |> lib.map lib.toString
            |> lib.concat lib.upperChars;

          workspaces =
            persistent-workspaces
            |> lib.flip lib.genAttrs' (value: {
              name = lib.toLower value;
              inherit value;
            })
            |> (x: x // {inherit __functor;});
        in {
          config-version = 2;
          auto-reload-config = true;

          inherit persistent-workspaces;

          after-startup-command = [
            "move-workspace-to-monitor --workspace 6 secondary"
            "move-workspace-to-monitor --workspace 7 secondary"
            "move-workspace-to-monitor --workspace 8 secondary"
            "move-workspace-to-monitor --workspace 9 secondary"
            "move-workspace-to-monitor --workspace M secondary"
            "move-workspace-to-monitor --workspace S secondary"
            "move-workspace-to-monitor --workspace O secondary"
          ];

          automatically-unhide-macos-hidden-apps = false;
          default-root-container-layout = "tiles";
          default-root-container-orientation = "auto";
          enable-normalization-flatten-containers = true;
          enable-normalization-opposite-orientation-for-nested-containers = true;

          exec = {
            env-vars.PATH = lib.makeBinPath [
              pkgs.ghostty-bin
            ];
            inherit-env-vars = true;
          };
          focus-follows-mouse = {enabled = false;};

          accordion-padding = 32;
          gaps =
            {
              inner = ["horizontal" "vertical"];
              outer = ["top" "left" "bottom" "right"];
            }
            |> lib.mapAttrs (_: dir: lib.genAttrs dir (lib.const 16));

          key-mapping = {preset = "qwerty";};

          mode.lock.binding =
            {
              h = "focus left --boundaries all-monitors-outer-frame --boundaries-action stop";
              j = "focus down --boundaries all-monitors-outer-frame --boundaries-action fail || workspace next";
              k = "focus up --boundaries all-monitors-outer-frame --boundaries-action fail || workspace prev";
              l = "focus right --boundaries all-monitors-outer-frame --boundaries-action stop";
            }
            // (hjkl (key: dir: lib.nameValuePair "cmd-${key}" "swap ${dir}"))
            // (hjkl (key: dir: lib.nameValuePair "shift-${key}" "join-with ${dir}"))
            // {
              w = ["move up --boundaries all-monitors-outer-frame --boundaries-action fail || move-node-to-workspace --focus-follows-window prev"];
              a = ["move left --boundaries all-monitors-outer-frame --boundaries-action create-implicit-container"];
              s = ["move down --boundaries all-monitors-outer-frame --boundaries-action fail || move-node-to-workspace --focus-follows-window next"];
              d = ["move right --boundaries all-monitors-outer-frame --boundaries-action create-implicit-container"];
            }
            // {
              ctrl-alt-cmd-shift-w = ["join-with up || move-node-to-workspace next --focus-follows-window" "mode main"];
              ctrl-alt-cmd-shift-a = ["join-with left || move left" "mode main"];
              ctrl-alt-cmd-shift-s = ["join-with down || move-node-to-workspace prev --focus-follows-window" "mode main"];
              ctrl-alt-cmd-shift-d = ["join-with right || move right" "mode main"];
            }
            // {
              f = "list-workspaces --monitor all | workspace --wrap-around --stdin next";
              b = "list-workspaces --monitor all | workspace --wrap-around --stdin prev";
            }
            // {
              esc = "mode main";
              ctrl-alt-cmd-shift-g = "mode lock";
              ctrl-alt-cmd-shift-q = "mode workspace";
              semicolon = "exec-and-forget ghostty";
            };

          mode.main.binding =
            ({
                h = "focus left --boundaries all-monitors-outer-frame --boundaries-action stop";
                j = "focus down --boundaries all-monitors-outer-frame --boundaries-action fail || workspace next";
                k = "focus up --boundaries all-monitors-outer-frame --boundaries-action fail || workspace prev";
                l = "focus right --boundaries all-monitors-outer-frame --boundaries-action stop";
              }
              # Karabiner sends these for Tab + thumb + hjkl.
              // lib.concatMapAttrs (name: action:
                lib.mapAttrs' (key: spareKey:
                  lib.nameValuePair spareKey windowCommands.${name}.${directions.${key}})
                action.aerospace)
              actions
              // {
                n = "list-workspaces --monitor all --empty no | workspace --wrap-around --stdin next";
                p = "list-workspaces --monitor all --empty no | workspace --wrap-around --stdin prev";
              }
              // {
                b = "list-workspaces --monitor all | workspace --wrap-around --stdin prev";
                f = "list-workspaces --monitor all | workspace --wrap-around --stdin next";
              }
              // {
                "0" = "balance-sizes";
                equal = "resize smart +50";
                minus = "resize smart -50";
              }
              // {
                leftSquareBracket = "focus-monitor --wrap-around prev";
                rightSquareBracket = "focus-monitor --wrap-around next";
              }
              // {
                backslash = "move-workspace-to-monitor --wrap-around next";
                e = "layout accordion horizontal vertical";
                g = "mode lock";
                m = "move-node-to-monitor --wrap-around --focus-follows-window next";
                o = "focus-back-and-forth || workspace-back-and-forth";
                q = "mode workspace";
                r = "layout tiles horizontal vertical";
                semicolon = "exec-and-forget ghostty";
                space = "fullscreen";
                t = "exec-and-forget ghostty --title=tuxedo --env=TODO_DIR=$HOME/todo -e tuxedo";
                u = "layout floating tiling";
                z = "workspace-back-and-forth";
              })
            |> lib.mapAttrs' (name: value: {
              name = "ctrl-alt-cmd-shift-${name}";
              inherit value;
            });

          mode.workspace.binding =
            {
              ctrl-alt-cmd-shift-g = "mode lock";
              ctrl-alt-cmd-shift-q = "mode workspace";
              esc = "mode main";
            }
            // (workspaces (key: ws: {
              name = key;
              value = ["workspace --auto-back-and-forth ${ws}" "mode main"];
            }))
            // (workspaces (key: ws: {
              name = "shift-${key}";
              value = ["move-node-to-workspace --focus-follows-window ${ws}" "mode main"];
            }));

          on-focused-monitor-changed = ["move-mouse monitor-lazy-center"];
          on-mode-changed = [];
          on-window-detected =
            ({
                "com.apple.MobileSMS" = "C";
                "com.fastmail.mac.Fastmail" = "E";
                "com.google.Chrome" = "W";
                "com.google.Chrome.app.fmgjjmmmlfnkbppncabfkddbjimcfncm" = "E";
                "com.google.Chrome.app.kjgfgldnnfoeklkmfkjfagphfepbbdan" = "O";
                "com.spotify.client" = "M";
                "com.tinyspeck.slackmacgap" = "S";
                "com.vivaldi.Vivaldi" = "P";
                "net.whatsapp.WhatsApp" = "C";
                "org.whispersystems.signal-desktop" = "C";
                "se.johnste.finicky" = "F";
              }
              |> lib.mapAttrsToList (name: value: {
                "if" = "test %{app-bundle-id} = ${name}";
                run = ["move-node-to-workspace ${value}"];
              }))
            ++ ([
                "com.xiaomi.mihome"
                "se.johnste.finicky"
              ]
              |> lib.map (name: {
                "if" = "test %{app-bundle-id} = ${name}";
                run = ["layout floating"];
              }));
          workspace-to-monitor-force-assignment = {
            "1" = "main";
            "9" = "secondary";
          };
        };
      };
    };
  };
}
