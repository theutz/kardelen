{den, ...}: {
  den.aspects.karabiner = {
    includes = [den.aspects.mutable-config];
    homeManager = {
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
          global.show_in_menu_bar = false;

          profiles = [
            {
              name = "Default profile";

              complex_modifications.rules = [
                {
                  description = "Map Tab to Hyper when held";
                  manipulators = [
                    {
                      type = "basic";
                      from = {
                        key_code = "tab";
                        modifiers.optional = ["any"];
                      };
                      parameters = {
                        "basic.to_if_alone_timeout_milliseconds" = 200;
                        "basic.to_if_held_down_threshold_milliseconds" = 10;
                      };
                      to_if_alone = [{key_code = "tab";}];
                      to_if_held_down = [
                        {
                          key_code = "left_command";
                          modifiers = ["left_control" "left_option" "left_shift"];
                        }
                      ];
                    }
                  ];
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
