{
  den.aspects.aerospace = {
    homeManager = {
      config,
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

          inherit (import ./_window-actions.nix) directions actions places reserved sends;

          # Main mode, by key: Tab + that key runs `run`. `desc` is what the
          # shortcut search (Tab + /) shows.
          mainShortcuts = {
            h = {
              run = "focus left --boundaries all-monitors-outer-frame --boundaries-action stop";
              desc = "Focus the window to the left";
            };
            j = {
              run = "focus down --boundaries all-monitors-outer-frame --boundaries-action fail || workspace next";
              desc = "Focus the window below, or the next workspace";
            };
            k = {
              run = "focus up --boundaries all-monitors-outer-frame --boundaries-action fail || workspace prev";
              desc = "Focus the window above, or the previous workspace";
            };
            l = {
              run = "focus right --boundaries all-monitors-outer-frame --boundaries-action stop";
              desc = "Focus the window to the right";
            };
            n = {
              run = "list-workspaces --monitor all --empty no | workspace --wrap-around --stdin next";
              desc = "Go to the next workspace that has windows";
            };
            p = {
              run = "list-workspaces --monitor all --empty no | workspace --wrap-around --stdin prev";
              desc = "Go to the previous workspace that has windows";
            };
            b = {
              run = "list-workspaces --monitor all | workspace --wrap-around --stdin prev";
              desc = "Go to the previous workspace, even if empty";
            };
            f = {
              run = "list-workspaces --monitor all | workspace --wrap-around --stdin next";
              desc = "Go to the next workspace, even if empty";
            };
            "0" = {
              run = "balance-sizes";
              desc = "Resize all windows to equal sizes";
            };
            equal = {
              run = "resize smart +50";
              desc = "Resize the window larger";
            };
            minus = {
              run = "resize smart -50";
              desc = "Resize the window smaller";
            };
            leftSquareBracket = {
              run = "focus-monitor --wrap-around prev";
              desc = "Focus the previous monitor";
            };
            rightSquareBracket = {
              run = "focus-monitor --wrap-around next";
              desc = "Focus the next monitor";
            };
            e = {
              run = "layout accordion horizontal vertical";
              desc = "Layout: accordion (again to change direction)";
            };
            g = {
              run = "mode workspace";
              desc = "Pick a workspace (then press its key, or Esc)";
            };
            o = {
              run = "focus-back-and-forth || workspace-back-and-forth";
              desc = "Go back to the last window";
            };
            r = {
              run = "layout tiles horizontal vertical";
              desc = "Layout: tiles (again to change direction)";
            };
            semicolon = {
              run = "exec-and-forget ghostty";
              desc = "Open a terminal";
            };
            slash = {
              run = "exec-and-forget ${lib.getExe aerospaceKeysWindow}";
              desc = "Open this shortcut search";
            };
            space = {
              run = "fullscreen";
              desc = "Toggle fullscreen";
            };
            t = {
              run = "exec-and-forget ghostty --title=tuxedo --env=TODO_DIR=$HOME/todo -e tuxedo";
              desc = "Open the to-do list";
            };
            u = {
              run = "layout floating tiling";
              desc = "Toggle floating";
            };
            z = {
              run = "workspace-back-and-forth";
              desc = "Go back to the last workspace";
            };
          };

          # The same for each thumb action, by direction.
          windowShortcuts = {
            move = {
              left = {
                run = ["move left --boundaries all-monitors-outer-frame --boundaries-action create-implicit-container"];
                desc = "Move the window left";
              };
              down = {
                run = ["move down --boundaries all-monitors-outer-frame --boundaries-action fail || move-node-to-workspace --focus-follows-window next"];
                desc = "Move the window down, or to the next workspace";
              };
              up = {
                run = ["move up --boundaries all-monitors-outer-frame --boundaries-action fail || move-node-to-workspace --focus-follows-window prev"];
                desc = "Move the window up, or to the previous workspace";
              };
              right = {
                run = ["move right --boundaries all-monitors-outer-frame --boundaries-action create-implicit-container"];
                desc = "Move the window right";
              };
            };
            swap = lib.genAttrs (lib.attrValues directions) (dir: {
              run = "swap ${dir}";
              desc = "Swap with the window ${where.${dir}}";
            });
            join = lib.genAttrs (lib.attrValues directions) (dir: {
              run = "join-with ${dir}";
              desc = "Join with the window ${where.${dir}}";
            });
          };

          # The same for each thing the thumb can send, by place.
          sendShortcuts = let
            toPlace = {
              prevMonitor = "previous monitor";
              nextMonitor = "next monitor";
              prevWorkspace = "previous workspace in use";
              nextWorkspace = "next workspace in use";
              prevAnyWorkspace = "previous workspace, even if empty";
              nextAnyWorkspace = "next workspace, even if empty";
            };
            sendWindow = flags: note:
              lib.mapAttrs (place: run: {
                inherit run;
                desc = "Send window to ${toPlace.${place}}, ${note}";
              }) {
                prevMonitor = "move-node-to-monitor --wrap-around ${flags}prev";
                nextMonitor = "move-node-to-monitor --wrap-around ${flags}next";
                prevWorkspace = "list-workspaces --monitor all --empty no | move-node-to-workspace --wrap-around --stdin ${flags}prev";
                nextWorkspace = "list-workspaces --monitor all --empty no | move-node-to-workspace --wrap-around --stdin ${flags}next";
                prevAnyWorkspace = "list-workspaces --monitor all | move-node-to-workspace --wrap-around --stdin ${flags}prev";
                nextAnyWorkspace = "list-workspaces --monitor all | move-node-to-workspace --wrap-around --stdin ${flags}next";
              };
          in {
            follow = sendWindow "--focus-follows-window " "follow";
            stay = sendWindow "" "stay";
            workspace = {
              prevMonitor = {
                run = "move-workspace-to-monitor --wrap-around prev";
                desc = "Send whole workspace to previous monitor";
              };
              nextMonitor = {
                run = "move-workspace-to-monitor --wrap-around next";
                desc = "Send whole workspace to next monitor";
              };
            };
          };
          where = {
            left = "to the left";
            down = "below";
            up = "above";
            right = "to the right";
          };

          keyLabels = {
            equal = "=";
            leftSquareBracket = "[";
            minus = "-";
            rightSquareBracket = "]";
            semicolon = ";";
            slash = "/";
            space = "Space";
          };

          # Rows show the keys to press, never the spare keys Karabiner sends.
          # Sorted by description, so related shortcuts sit together.
          shortcutList = let
            row = keys: desc: {inherit keys desc;};
            tabRow = {
              cmd ? false,
              opt ? false,
              ...
            }: key:
              row "Tab + ${lib.optionalString cmd "Cmd + "}${lib.optionalString opt "Option + "}${keyLabels.${key} or key}";
          in
            lib.mapAttrsToList (key: shortcut: tabRow {} key shortcut.desc) mainShortcuts
            ++ lib.concatLists (lib.mapAttrsToList (name: action:
              lib.mapAttrsToList (key: dir: tabRow action key windowShortcuts.${name}.${dir}.desc) directions)
            actions)
            ++ lib.concatLists (lib.mapAttrsToList (name: send:
              lib.mapAttrsToList (place: _: tabRow send places.${place}.aerospace sendShortcuts.${name}.${place}.desc) send.spares)
            sends)
            ++ [
              (row "Tab + g, letter or 1-9" "Go to that workspace")
              (row "Tab + g, Cmd + the same" "Send window to that workspace, follow")
              (row "Tab + g, Option + the same" "Send window to that workspace, stay")
            ]
            |> lib.sortOn (r: r.desc)
            |> lib.concatMapStrings (r: "${r.keys}${lib.fixedWidthString (28 - lib.stringLength r.keys) " " ""}${r.desc}\n")
            |> pkgs.writeText "aerospace-shortcuts";

          aerospaceKeys = pkgs.writeShellApplication {
            name = "aerospace-keys";
            runtimeInputs = [pkgs.fzf];
            # Only for looking things up: Enter and Esc both just close it.
            text = ''
              FZF_DEFAULT_OPTS="" fzf --layout=reverse --color=base16 --no-info \
                --prompt='Shortcuts: ' < ${shortcutList} > /dev/null || true
            '';
          };

          # Opens the search in the middle of the focused monitor. Ghostty only
          # takes a position in points, so this works it out from the size
          # that 80x24 cells have at the configured font.
          aerospaceKeysWindow = pkgs.writeShellApplication {
            name = "aerospace-keys-window";
            runtimeInputs = [config.programs.aerospace.package];
            text = ''
              width=768 height=544
              position=()
              if screen=$(aerospace list-monitors --focused --format '%{monitor-appkit-nsscreen-screens-id}') &&
                size=$(/usr/bin/osascript -l JavaScript -e '
                  ObjC.import("AppKit");
                  function run(argv) {
                    const size = ObjC.unwrap($.NSScreen.screens)[argv[0] - 1].visibleFrame.size;
                    return Math.round(size.width) + " " + Math.round(size.height);
                  }' "$screen"); then
                read -r screen_width screen_height <<< "$size"
                position=(
                  "--window-position-x=$(((screen_width - width) / 2))"
                  "--window-position-y=$(((screen_height - height) / 2))"
                )
              fi
              exec ghostty --title=aerospace-keys --window-width=80 --window-height=24 \
                "''${position[@]}" -e ${lib.getExe aerospaceKeys}
            '';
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

          mode.main.binding =
            lib.mapAttrs' (key: shortcut:
              lib.nameValuePair (reserved.${key}.aerospace or key) shortcut.run)
            mainShortcuts
            # Karabiner sends these for Tab + thumb + hjkl.
            // lib.concatMapAttrs (name: action:
              lib.mapAttrs' (key: spareKey:
                lib.nameValuePair spareKey windowShortcuts.${name}.${directions.${key}}.run)
              action.aerospace)
            actions
            # And these for Tab + thumb + [ ] n p f b.
            // lib.concatMapAttrs (name: send:
              lib.mapAttrs' (place: spare:
                lib.nameValuePair spare.aerospace sendShortcuts.${name}.${place}.run)
              send.spares)
            sends
            |> lib.mapAttrs' (name: value: {
              name = "ctrl-alt-cmd-shift-${name}";
              inherit value;
            });

          mode.workspace.binding =
            {
              esc = "mode main";
              ctrl-alt-cmd-shift-esc = "mode main";
            }
            // (workspaces (key: ws: {
              name = key;
              value = ["workspace --auto-back-and-forth ${ws}" "mode main"];
            }))
            # With Tab still held. For Cmd and Option, Karabiner takes Hyper
            # off, so those need no second binding.
            // (workspaces (key: ws: {
              name = "ctrl-alt-cmd-shift-${key}";
              value = ["workspace --auto-back-and-forth ${ws}" "mode main"];
            }))
            // (workspaces (key: ws: {
              name = "cmd-${key}";
              value = ["move-node-to-workspace --focus-follows-window ${ws}" "mode main"];
            }))
            // (workspaces (key: ws: {
              name = "alt-${key}";
              value = ["move-node-to-workspace ${ws}" "mode main"];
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
              }))
            ++ [
              {
                "if" = "test %{window-title} = aerospace-keys";
                run = ["layout floating"];
              }
            ];
        };
      };
    };
  };
}
