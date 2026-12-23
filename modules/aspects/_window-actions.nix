# Window actions picked by the left thumb while Tab (Hyper) is held.
# karabiner.nix sends each `run` to the relay in aerospace.nix, which has
# AeroSpace run it. Shortcuts use AeroSpace's names for keys.
{
  config,
  lib,
}: let
  directions = {
    h = {
      dir = "left";
      where = "to the left";
    };
    j = {
      dir = "down";
      where = "below";
    };
    k = {
      dir = "up";
      where = "above";
    };
    l = {
      dir = "right";
      where = "to the right";
    };
  };
  eachDirection = command: verb:
    lib.mapAttrs (_: {
      dir,
      where,
    }: {
      run = "${command} ${dir}";
      desc = "${verb} with the window ${where}";
    })
    directions;

  used = "list-workspaces --monitor all --empty no";
  all = "list-workspaces --monitor all";
  sendWindow = flags: note:
    lib.mapAttrs (_: {
      run,
      to,
    }: {
      inherit run;
      desc = "Send window to ${to}, ${note}";
    }) {
      leftSquareBracket = {
        run = "move-node-to-monitor --wrap-around ${flags}prev";
        to = "previous monitor";
      };
      rightSquareBracket = {
        run = "move-node-to-monitor --wrap-around ${flags}next";
        to = "next monitor";
      };
      p = {
        run = "${used} | move-node-to-workspace --wrap-around --stdin ${flags}prev";
        to = "previous workspace in use";
      };
      n = {
        run = "${used} | move-node-to-workspace --wrap-around --stdin ${flags}next";
        to = "next workspace in use";
      };
      b = {
        run = "${all} | move-node-to-workspace --wrap-around --stdin ${flags}prev";
        to = "previous workspace, even if empty";
      };
      f = {
        run = "${all} | move-node-to-workspace --wrap-around --stdin ${flags}next";
        to = "next workspace, even if empty";
      };
    };
in {
  relaySocket = "${config.xdg.stateHome}/aerospace-relay.sock";

  # macOS keeps Hyper + / for system diagnostics, and AeroSpace never sees it.
  # Karabiner sends this key instead, which Apple keyboards don't have.
  reserved.slash = {
    aerospace = "f20";
    karabiner = "f20";
  };

  # A key left out acts as if no thumb key were held. The hint shows before the
  # second key is pressed, so it covers all of a thumb's shortcuts.
  thumbs = [
    {
      cmd = true;
      opt = false;
      hint = "Move";
      shortcuts =
        {
          h = {
            run = "move left --boundaries all-monitors-outer-frame --boundaries-action create-implicit-container";
            desc = "Move the window left";
          };
          j = {
            run = "move down --boundaries all-monitors-outer-frame --boundaries-action fail || move-node-to-workspace --focus-follows-window next";
            desc = "Move the window down, or to the next workspace";
          };
          k = {
            run = "move up --boundaries all-monitors-outer-frame --boundaries-action fail || move-node-to-workspace --focus-follows-window prev";
            desc = "Move the window up, or to the previous workspace";
          };
          l = {
            run = "move right --boundaries all-monitors-outer-frame --boundaries-action create-implicit-container";
            desc = "Move the window right";
          };
        }
        // sendWindow "--focus-follows-window " "follow";
    }
    {
      cmd = false;
      opt = true;
      hint = "Join / Send away";
      shortcuts = eachDirection "join-with" "Join" // sendWindow "" "stay";
    }
    {
      cmd = true;
      opt = true;
      hint = "Swap / Workspace";
      shortcuts =
        eachDirection "swap" "Swap"
        // {
          leftSquareBracket = {
            run = "move-workspace-to-monitor --wrap-around prev";
            desc = "Send whole workspace to previous monitor";
          };
          rightSquareBracket = {
            run = "move-workspace-to-monitor --wrap-around next";
            desc = "Send whole workspace to next monitor";
          };
        };
    }
  ];
}
