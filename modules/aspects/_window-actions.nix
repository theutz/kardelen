# Window actions picked by the left thumb while Tab (Hyper) is held.
# karabiner.nix turns thumb + hjkl into Hyper + one of these spare keys, and
# aerospace.nix binds the same keys.
let
  keys = h: j: k: l: {inherit h j k l;};
in {
  directions = keys "left" "down" "up" "right";

  # macOS keeps Hyper + / for system diagnostics, and AeroSpace never sees it.
  # Karabiner sends these keys instead.
  reserved = {
    slash = {
      aerospace = "keypad9";
      karabiner = "keypad_9";
    };
  };

  actions = {
    move = {
      cmd = true;
      opt = false;
      hint = "Move";
      aerospace = keys "left" "down" "up" "right";
      karabiner = keys "left_arrow" "down_arrow" "up_arrow" "right_arrow";
    };
    swap = {
      cmd = true;
      opt = true;
      hint = "Swap";
      aerospace = keys "keypad1" "keypad2" "keypad3" "keypad4";
      karabiner = keys "keypad_1" "keypad_2" "keypad_3" "keypad_4";
    };
    join = {
      cmd = false;
      opt = true;
      hint = "Join";
      aerospace = keys "keypad5" "keypad6" "keypad7" "keypad8";
      karabiner = keys "keypad_5" "keypad_6" "keypad_7" "keypad_8";
    };
  };
}
