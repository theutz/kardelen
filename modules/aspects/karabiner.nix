{den, ...}: {
  den.aspects.karabiner = {
    includes = [den.aspects.mutable-config];
    homeManager = {
      config,
      lib,
      ...
    }: let
      configFile = lib.escapeShellArg "${config.xdg.configHome}/karabiner/karabiner.json";

      # Tab held is Hyper. The left thumb then picks what other keys do; see
      # docs/superpowers/specs/2026-12-23-aerospace-thumb-layer-design.md,
      # 2026-12-23-aerospace-send-windows-design.md and
      # 2026-12-23-aerospace-relay-design.md.
      inherit (import ./_window-actions.nix {inherit config lib;}) relaySocket reserved thumbs;

      setVar = name: value: {set_variable = {inherit name value;};};
      whenVar = name: on: {
        type =
          if on
          then "variable_if"
          else "variable_unless";
        inherit name;
        value = 1;
      };
      whenThumbs = {
        cmd,
        opt,
        ...
      }: [
        (whenVar "thumb_cmd" cmd)
        (whenVar "thumb_opt" opt)
      ];
      hintFor = cmd: opt:
        (lib.findFirst (thumb: thumb.cmd == cmd && thumb.opt == opt) null thumbs).hint;
      showHint = text: {
        set_notification_message = {
          id = "aerospace-action";
          # Karabiner's own padding is tight and fixed. Empty text hides it.
          text = lib.optionalString (text != "") "  ${text}  ";
        };
      };
      from = key_code: {
        inherit key_code;
        modifiers.optional = ["any"];
      };

      # One rule per thumb state, so Tab can show the hint for a thumb key
      # that was already down.
      tabRule = thumbs: {
        type = "basic";
        from = from "tab";
        conditions = whenThumbs thumbs;
        parameters = {
          "basic.to_if_alone_timeout_milliseconds" = 200;
          "basic.to_if_held_down_threshold_milliseconds" = 10;
        };
        to_if_alone = [{key_code = "tab";}];
        # Not in to_if_held_down: any key pressed before the threshold cancels
        # that, and Tab + Cmd + h would become Cmd + h.
        to = [(setVar "hyper_held" 1)];
        # Hyper goes last: only the last event stays held.
        to_if_held_down =
          lib.optional (thumbs ? hint) (showHint thumbs.hint)
          ++ [
            {
              key_code = "left_command";
              modifiers = ["left_control" "left_option" "left_shift"];
            }
          ];
        to_after_key_up = [(setVar "hyper_held" 0) (setVar "picking" 0) (showHint "")];
      };

      # A thumb key is noted in case Tab is or gets held, and always stays a
      # normal modifier: Hyper contains it anyway, and it must still be down
      # if Tab is released first.
      thumbRules = {
        key,
        var,
        otherVar,
        hint,
      }: let
        rule = conditions: events: {
          type = "basic";
          from = from key;
          inherit conditions;
          to = [(setVar var 1)] ++ events ++ [{key_code = key;}];
          to_after_key_up = [(setVar var 0) (showHint "")];
        };
      in [
        (rule [(whenVar "hyper_held" true) (whenVar otherVar true)] [(showHint (hintFor true true))])
        (rule [(whenVar "hyper_held" true) (whenVar otherVar false)] [(showHint hint)])
        (rule [(whenVar "hyper_held" false)] [])
      ];

      hyper = key_code: {
        inherit key_code;
        modifiers = ["left_command" "left_control" "left_option" "left_shift"];
      };

      whenHeld = conditions: key: event: {
        type = "basic";
        from = from key;
        conditions = [(whenVar "hyper_held" true)] ++ conditions;
        to = [event];
      };

      # Tab + g puts AeroSpace in its workspace mode. `picking` notes that until
      # a workspace is chosen or Tab comes up, so that the next key can keep
      # its thumb key: AeroSpace can't tell Hyper from Hyper + Cmd.
      pickingRules = let
        pickRule = key: conditions: event: {
          type = "basic";
          from = from key;
          conditions = [(whenVar "hyper_held" true) (whenVar "picking" true)] ++ conditions;
          to = [(setVar "picking" 0) event];
        };
        # Mandatory modifiers are left out of what is sent, which removes Hyper.
        withoutHyper = rule: rule // {from = rule.from // {modifiers.mandatory = ["command" "control" "option" "shift"];};};
        thumbRule = key: thumbs: modifier:
          withoutHyper (pickRule key (whenThumbs thumbs) {
            key_code = key;
            modifiers = [modifier];
          });
        workspaceRules = key: [
          (thumbRule key {
            cmd = true;
            opt = false;
          } "left_command")
          (thumbRule key {
            cmd = false;
            opt = true;
          } "left_option")
          (pickRule key [] (hyper key))
        ];
      in
        lib.concatMap workspaceRules (lib.lowerChars ++ map toString (lib.range 1 9))
        ++ map (key: pickRule key [] (hyper "escape")) ["escape" "caps_lock"]
        ++ [
          {
            type = "basic";
            from = from "g";
            conditions = [(whenVar "hyper_held" true)];
            to = [(setVar "picking" 1) (hyper "g")];
          }
        ];

      # AeroSpace can't tell these from plain Tab shortcuts, as Hyper already has
      # Cmd and Option in it. So no key is sent, only the command to run.
      karabinerKeys = {
        leftSquareBracket = "open_bracket";
        rightSquareBracket = "close_bracket";
      };
      shortcutRules = thumb:
        lib.mapAttrsToList (key: shortcut:
          whenHeld (whenThumbs thumb) (karabinerKeys.${key} or key) {
            send_user_command = {
              endpoint = relaySocket;
              payload = {inherit (shortcut) run;};
            };
          })
        thumb.shortcuts;
    in {
      # Karabiner can miss a switch rewriting its config, and keeps running the
      # old rules. Restart its user server, which reloads the config, but only
      # when the file changed: the restart briefly drops all remapping.
      home.activation.karabinerChecksum =
        lib.hm.dag.entryBefore ["mutableConfig"]
        # bash
        ''
          karabinerBefore=$(cksum < ${configFile} 2>/dev/null || true)
        '';
      home.activation.reloadKarabiner =
        lib.hm.dag.entryAfter ["mutableConfig"]
        # bash
        ''
          karabinerService="gui/$UID/org.pqrs.service.agent.Karabiner-Console-User-Server-v3"
          if [[ "$(cksum < ${configFile} 2>/dev/null || true)" != "$karabinerBefore" ]] \
            && /bin/launchctl print "$karabinerService" >/dev/null 2>&1; then
            run /bin/launchctl kickstart -k "$karabinerService" \
              || warnEcho "Could not reload Karabiner; restart it manually"
          fi
        '';

      # Karabiner-Elements itself stays a Homebrew cask (see homebrew.nix): it
      # installs a system driver, and nixpkgs lags well behind it.
      #
      # Karabiner rewrites karabiner.json from its settings window, so only
      # these keys are pinned and reset on every switch (a drift is reported);
      # everything else stays as Karabiner saved it.
      mutableConfig."karabiner/karabiner.json" = {
        format = "json";
        # Profiles merge by name, so Karabiner keeps `selected` and any other
        # profiles; lists inside a profile (rules, devices) are replaced.
        matchBy = "name";
        settings = {
          global = {
            show_in_menu_bar = false;

            # The thumb key hint. Karabiner can only put it in a corner,
            # in the system font. Colors are Rosé Pine and Dawn, #RRGGBBAA.
            notification_window_font_size = 28;
            notification_window_position = "bottom_left";
            notification_window_show_icon = false;
            notification_window_colors = {
              light = {
                background_color = "#faf4edff";
                text_color = "#286983ff";
              };
              dark = {
                background_color = "#191724ff";
                text_color = "#f6c177ff";
              };
            };
          };

          profiles = [
            {
              name = "Default profile";

              complex_modifications.rules = [
                {
                  description = "Map Tab to Hyper when held";
                  manipulators = map tabRule ([
                      {
                        cmd = false;
                        opt = false;
                      }
                    ]
                    ++ thumbs);
                }
                {
                  # Before the rules below, which use some of the same keys.
                  description = "Tab + g, then Cmd/Option + a workspace key, with Tab still held";
                  manipulators = pickingRules;
                }
                {
                  description = "Hold Tab + left Cmd/Option + a key: move, swap, join or send windows";
                  manipulators =
                    thumbRules {
                      key = "left_command";
                      var = "thumb_cmd";
                      otherVar = "thumb_opt";
                      hint = hintFor true false;
                    }
                    ++ thumbRules {
                      key = "left_option";
                      var = "thumb_opt";
                      otherVar = "thumb_cmd";
                      hint = hintFor false true;
                    }
                    ++ lib.concatMap shortcutRules thumbs;
                }
                {
                  description = "Tab + /: search AeroSpace shortcuts (macOS reserves Hyper + /)";
                  manipulators = lib.mapAttrsToList (key: spare: whenHeld [] key (hyper spare.karabiner)) reserved;
                }
                {
                  description = "Block Tab + . and Tab + , (macOS collects diagnostics on Hyper + them)";
                  manipulators =
                    map (key: {
                      type = "basic";
                      from = from key;
                      conditions = [(whenVar "hyper_held" true)];
                      to = [{key_code = "vk_none";}];
                    })
                    ["period" "comma"];
                }
                {
                  description = "Change caps_lock to left_control if pressed with other keys, change caps_lock to escape if pressed alone.";
                  manipulators = [
                    {
                      type = "basic";
                      from = {
                        key_code = "caps_lock";
                        modifiers.optional = ["any"];
                      };
                      to = [{key_code = "left_control";}];
                      to_if_alone = [{key_code = "escape";}];
                    }
                  ];
                }
              ];

              devices = let
                # Swap the key left of 1 (disabled) with the ISO key next to
                # left shift (now backtick).
                isoBacktick = [
                  {
                    from.key_code = "grave_accent_and_tilde";
                    to = [{key_code = "vk_none";}];
                  }
                  {
                    from.key_code = "non_us_backslash";
                    to = [{key_code = "grave_accent_and_tilde";}];
                  }
                ];
              in [
                {
                  identifiers.is_keyboard = true;
                  simple_modifications = isoBacktick;
                }
                {
                  identifiers = {
                    is_keyboard = true;
                    product_id = 45929;
                    vendor_id = 1133;
                  };
                  simple_modifications = isoBacktick;
                }
                {
                  identifiers = {
                    is_keyboard = true;
                    is_pointing_device = true;
                    product_id = 45913;
                    vendor_id = 1133;
                  };
                  ignore = false;
                }
              ];

              virtual_hid_keyboard.keyboard_type_v2 = "ansi";
            }
          ];
        };
      };
    };
  };
}
