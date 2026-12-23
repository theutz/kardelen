# Window actions picked by the left thumb while Tab (Hyper) is held.
# karabiner.nix turns thumb + a key into Hyper + one of these spare keys, and
# aerospace.nix binds the same keys. A hint shows before the second key is
# pressed, so it names what the thumb does with hjkl and with `places`.
let
  keys = h: j: k: l: {inherit h j k l;};
  spare = aerospace: karabiner: {inherit aerospace karabiner;};
in {
  directions = keys "left" "down" "up" "right";

  # macOS keeps Hyper + / for system diagnostics, and AeroSpace never sees it.
  # Karabiner sends these keys instead. The keypad / and . count as the main
  # ones there, so they can't be spare keys either.
  reserved = {
    slash = spare "keypad9" "keypad_9";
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
      hint = "Swap / Workspace";
      aerospace = keys "keypad1" "keypad2" "keypad3" "keypad4";
      karabiner = keys "keypad_1" "keypad_2" "keypad_3" "keypad_4";
    };
    join = {
      cmd = false;
      opt = true;
      hint = "Join / Send away";
      aerospace = keys "keypad5" "keypad6" "keypad7" "keypad8";
      karabiner = keys "keypad_5" "keypad_6" "keypad_7" "keypad_8";
    };
  };

  # Keys that go somewhere: alone they take you, with a thumb key they send.
  places = {
    prevMonitor = spare "leftSquareBracket" "open_bracket";
    nextMonitor = spare "rightSquareBracket" "close_bracket";
    prevWorkspace = spare "p" "p";
    nextWorkspace = spare "n" "n";
    prevAnyWorkspace = spare "b" "b";
    nextAnyWorkspace = spare "f" "f";
  };

  # What goes there, by thumb. A place left out acts as if no thumb key were
  # held.
  sends = {
    follow = {
      cmd = true;
      opt = false;
      spares = {
        prevMonitor = spare "keypad0" "keypad_0";
        nextMonitor = spare "keypadPlus" "keypad_plus";
        prevWorkspace = spare "keypadMinus" "keypad_hyphen";
        nextWorkspace = spare "keypadMultiply" "keypad_asterisk";
        prevAnyWorkspace = spare "keypadClear" "keypad_num_lock";
        nextAnyWorkspace = spare "f13" "f13";
      };
    };
    stay = {
      cmd = false;
      opt = true;
      spares = {
        prevMonitor = spare "keypadEnter" "keypad_enter";
        nextMonitor = spare "keypadEqual" "keypad_equal_sign";
        prevWorkspace = spare "f16" "f16";
        nextWorkspace = spare "f17" "f17";
        prevAnyWorkspace = spare "f15" "f15";
        nextAnyWorkspace = spare "f20" "f20";
      };
    };
    workspace = {
      cmd = true;
      opt = true;
      spares = {
        prevMonitor = spare "f18" "f18";
        nextMonitor = spare "f19" "f19";
      };
    };
  };
}
