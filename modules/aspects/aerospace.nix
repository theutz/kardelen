{
  den.aspects.aerospace = {
    homeManager = {
      programs.aerospace = {
        enable = true;
        launchd = {
          enable = true;
          keepAlive = true;
        };
        settings = {
          accordion-padding = 32;
          after-startup-command = ["move-workspace-to-monitor --workspace 6 secondary" "move-workspace-to-monitor --workspace 7 secondary" "move-workspace-to-monitor --workspace 8 secondary" "move-workspace-to-monitor --workspace 9 secondary" "move-workspace-to-monitor --workspace M secondary" "move-workspace-to-monitor --workspace S secondary" "move-workspace-to-monitor --workspace O secondary"];
          auto-reload-config = true;
          automatically-unhide-macos-hidden-apps = false;
          config-version = 2;
          default-root-container-layout = "tiles";
          default-root-container-orientation = "auto";
          enable-normalization-flatten-containers = true;
          enable-normalization-opposite-orientation-for-nested-containers = true;
          exec = {
            env-vars = {PATH = "/opt/homebrew/bin:/Applications/Ghostty.app/Contents/MacOS:\${PATH}";};
            inherit-env-vars = true;
          };
          focus-follows-mouse = {enabled = false;};
          gaps = {
            inner = {
              horizontal = 16;
              vertical = 16;
            };
            outer = {
              bottom = 16;
              left = 16;
              right = 16;
              top = 16;
            };
          };
          key-mapping = {preset = "qwerty";};
          mode = {
            lock = {
              binding = {
                a = ["move left --boundaries all-monitors-outer-frame --boundaries-action create-implicit-container"];
                b = "list-workspaces --monitor all | workspace --wrap-around --stdin prev";
                cmd-h = "swap left";
                cmd-j = "swap down";
                cmd-k = "swap up";
                cmd-l = "swap right";
                ctrl-alt-cmd-shift-a = ["join-with left || move left" "mode main"];
                ctrl-alt-cmd-shift-d = ["join-with right || move right" "mode main"];
                ctrl-alt-cmd-shift-g = "mode lock";
                ctrl-alt-cmd-shift-q = "mode workspace";
                ctrl-alt-cmd-shift-s = ["join-with down || move-node-to-workspace prev --focus-follows-window" "mode main"];
                ctrl-alt-cmd-shift-w = ["join-with up || move-node-to-workspace next --focus-follows-window" "mode main"];
                d = ["move right --boundaries all-monitors-outer-frame --boundaries-action create-implicit-container"];
                esc = "mode main";
                f = "list-workspaces --monitor all | workspace --wrap-around --stdin next";
                h = "focus left --boundaries all-monitors-outer-frame --boundaries-action stop";
                j = "focus down --boundaries all-monitors-outer-frame --boundaries-action fail || workspace next";
                k = "focus up --boundaries all-monitors-outer-frame --boundaries-action fail || workspace prev";
                l = "focus right --boundaries all-monitors-outer-frame --boundaries-action stop";
                s = ["move down --boundaries all-monitors-outer-frame --boundaries-action fail || move-node-to-workspace --focus-follows-window next"];
                semicolon = "exec-and-forget ghostty";
                shift-h = ["join-with left"];
                shift-j = ["join-with down"];
                shift-k = ["join-with up"];
                shift-l = ["join-with right"];
                w = ["move up --boundaries all-monitors-outer-frame --boundaries-action fail || move-node-to-workspace --focus-follows-window prev"];
              };
            };
            main = {
              binding = {
                ctrl-alt-cmd-shift-0 = "balance-sizes";
                ctrl-alt-cmd-shift-a = ["move left --boundaries all-monitors-outer-frame --boundaries-action create-implicit-container"];
                ctrl-alt-cmd-shift-b = "list-workspaces --monitor all | workspace --wrap-around --stdin prev";
                ctrl-alt-cmd-shift-backslash = "move-workspace-to-monitor --wrap-around next";
                ctrl-alt-cmd-shift-d = ["move right --boundaries all-monitors-outer-frame --boundaries-action create-implicit-container"];
                ctrl-alt-cmd-shift-e = "layout accordion horizontal vertical";
                ctrl-alt-cmd-shift-equal = "resize smart +50";
                ctrl-alt-cmd-shift-f = "list-workspaces --monitor all | workspace --wrap-around --stdin next";
                ctrl-alt-cmd-shift-g = "mode lock";
                ctrl-alt-cmd-shift-h = "focus left --boundaries all-monitors-outer-frame --boundaries-action stop";
                ctrl-alt-cmd-shift-j = "focus down --boundaries all-monitors-outer-frame --boundaries-action fail || workspace next";
                ctrl-alt-cmd-shift-k = "focus up --boundaries all-monitors-outer-frame --boundaries-action fail || workspace prev";
                ctrl-alt-cmd-shift-l = "focus right --boundaries all-monitors-outer-frame --boundaries-action stop";
                ctrl-alt-cmd-shift-leftSquareBracket = "focus-monitor --wrap-around prev";
                ctrl-alt-cmd-shift-m = "move-node-to-monitor --wrap-around --focus-follows-window next";
                ctrl-alt-cmd-shift-minus = "resize smart -50";
                ctrl-alt-cmd-shift-n = "list-workspaces --monitor all --empty no | workspace --wrap-around --stdin next";
                ctrl-alt-cmd-shift-o = "focus-back-and-forth || workspace-back-and-forth";
                ctrl-alt-cmd-shift-p = "list-workspaces --monitor all --empty no | workspace --wrap-around --stdin prev";
                ctrl-alt-cmd-shift-q = "mode workspace";
                ctrl-alt-cmd-shift-r = "layout tiles horizontal vertical";
                ctrl-alt-cmd-shift-rightSquareBracket = "focus-monitor --wrap-around next";
                ctrl-alt-cmd-shift-s = ["move down --boundaries all-monitors-outer-frame --boundaries-action fail || move-node-to-workspace --focus-follows-window next"];
                ctrl-alt-cmd-shift-semicolon = "exec-and-forget ghostty";
                ctrl-alt-cmd-shift-space = "fullscreen";
                ctrl-alt-cmd-shift-t = "exec-and-forget ghostty --title=tuxedo --env=TODO_DIR=$HOME/todo -e tuxedo";
                ctrl-alt-cmd-shift-u = "layout floating tiling";
                ctrl-alt-cmd-shift-w = ["move up --boundaries all-monitors-outer-frame --boundaries-action fail || move-node-to-workspace --focus-follows-window prev"];
                ctrl-alt-cmd-shift-z = "workspace-back-and-forth";
              };
            };
            workspace = {
              binding = {
                "1" = ["workspace 1"];
                "2" = ["workspace 2"];
                "3" = ["workspace 3"];
                "4" = ["workspace 4"];
                "5" = ["workspace 5"];
                "6" = ["workspace 6"];
                "7" = ["workspace 7"];
                "8" = ["workspace 8"];
                "9" = ["workspace 9"];
                a = ["workspace A"];
                b = ["workspace B"];
                c = ["workspace C"];
                ctrl-alt-cmd-shift-g = "mode lock";
                ctrl-alt-cmd-shift-q = "mode workspace";
                d = ["workspace D"];
                e = ["workspace E"];
                esc = "mode main";
                f = ["workspace F"];
                g = ["workspace G"];
                i = ["workspace I"];
                m = ["workspace M"];
                n = ["workspace N"];
                o = ["workspace O"];
                p = ["workspace P"];
                q = ["workspace Q"];
                r = ["workspace R"];
                s = ["workspace S"];
                shift-1 = ["move-node-to-workspace --focus-follows-window 1" "mode main"];
                shift-2 = ["move-node-to-workspace --focus-follows-window 2" "mode main"];
                shift-3 = ["move-node-to-workspace --focus-follows-window 3" "mode main"];
                shift-4 = ["move-node-to-workspace --focus-follows-window 4" "mode main"];
                shift-5 = ["move-node-to-workspace --focus-follows-window 5" "mode main"];
                shift-6 = ["move-node-to-workspace --focus-follows-window 6" "mode main"];
                shift-7 = ["move-node-to-workspace --focus-follows-window 7" "mode main"];
                shift-8 = ["move-node-to-workspace --focus-follows-window 8" "mode main"];
                shift-9 = ["move-node-to-workspace --focus-follows-window 9" "mode main"];
                shift-a = ["move-node-to-workspace --focus-follows-window A" "mode main"];
                shift-b = ["move-node-to-workspace --focus-follows-window B" "mode main"];
                shift-c = ["move-node-to-workspace --focus-follows-window C" "mode main"];
                shift-d = ["move-node-to-workspace --focus-follows-window D" "mode main"];
                shift-e = ["move-node-to-workspace --focus-follows-window E" "mode main"];
                shift-f = ["move-node-to-workspace --focus-follows-window F" "mode main"];
                shift-g = ["move-node-to-workspace --focus-follows-window G" "mode main"];
                shift-i = ["move-node-to-workspace --focus-follows-window I" "mode main"];
                shift-m = ["move-node-to-workspace --focus-follows-window M" "mode main"];
                shift-n = ["move-node-to-workspace --focus-follows-window N" "mode main"];
                shift-o = ["move-node-to-workspace --focus-follows-window O" "mode main"];
                shift-p = ["move-node-to-workspace --focus-follows-window P" "mode main"];
                shift-q = ["move-node-to-workspace --focus-follows-window Q" "mode main"];
                shift-r = ["move-node-to-workspace --focus-follows-window R" "mode main"];
                shift-s = ["move-node-to-workspace --focus-follows-window S" "mode main"];
                shift-t = ["move-node-to-workspace --focus-follows-window T" "mode main"];
                shift-u = ["move-node-to-workspace --focus-follows-window U" "mode main"];
                shift-v = ["move-node-to-workspace --focus-follows-window V" "mode main"];
                shift-w = ["move-node-to-workspace --focus-follows-window W" "mode main"];
                shift-x = ["move-node-to-workspace --focus-follows-window X" "mode main"];
                shift-y = ["move-node-to-workspace --focus-follows-window Y" "mode main"];
                shift-z = ["move-node-to-workspace --focus-follows-window Z" "mode main"];
                t = ["workspace T"];
                u = ["workspace U"];
                v = ["workspace V"];
                w = ["workspace W"];
                x = ["workspace X"];
                y = ["workspace Y"];
                z = ["workspace Z"];
              };
            };
          };
          on-focused-monitor-changed = ["move-mouse monitor-lazy-center"];
          on-mode-changed = [];
          on-window-detected = [
            {
              "if" = "test %{app-bundle-id} = com.apple.MobileSMS";
              run = ["move-node-to-workspace C"];
            }
            {
              "if" = "test %{app-bundle-id} = com.fastmail.mac.Fastmail";
              run = ["move-node-to-workspace E"];
            }
            {
              "if" = "test %{app-bundle-id} = com.google.Chrome";
              run = ["move-node-to-workspace W"];
            }
            {
              "if" = "test %{app-bundle-id} = com.google.Chrome.app.fmgjjmmmlfnkbppncabfkddbjimcfncm";
              run = ["move-node-to-workspace E"];
            }
            {
              "if" = "test %{app-bundle-id} = com.google.Chrome.app.kjgfgldnnfoeklkmfkjfagphfepbbdan";
              run = ["move-node-to-workspace O"];
            }
            {
              "if" = "test %{app-bundle-id} = com.spotify.client";
              run = ["move-node-to-workspace M"];
            }
            {
              "if" = "test %{app-bundle-id} = com.tinyspeck.slackmacgap";
              run = ["move-node-to-workspace S"];
            }
            {
              "if" = "test %{app-bundle-id} = com.vivaldi.Vivaldi";
              run = ["move-node-to-workspace P"];
            }
            {
              "if" = "test %{app-bundle-id} = net.whatsapp.WhatsApp";
              run = ["move-node-to-workspace C"];
            }
            {
              "if" = "test %{app-bundle-id} = org.whispersystems.signal-desktop";
              run = ["move-node-to-workspace C"];
            }
            {
              "if" = "test %{app-bundle-id} = se.johnste.finicky";
              run = ["move-node-to-workspace F"];
            }
            {
              "if" = "test %{app-bundle-id} = com.xiaomi.mihome";
              run = ["layout floating"];
            }
          ];
          persistent-workspaces = ["1" "2" "3" "4" "5" "6" "7" "8" "9" "A" "B" "C" "D" "E" "F" "G" "I" "M" "N" "O" "P" "Q" "R" "S" "T" "U" "V" "W" "X" "Y" "Z"];
          # start-at-login = true;
          workspace-to-monitor-force-assignment = {
            "1" = "main";
            "9" = "secondary";
          };
        };
      };
    };
  };
}
