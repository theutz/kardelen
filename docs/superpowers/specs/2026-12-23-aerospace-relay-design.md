# Sending thumb shortcuts through a relay

Status: approved 2026-12-23, after a test with real key presses.

## Why

Tab held is Hyper, which already has Cmd and Option in it, so AeroSpace can't
tell Tab + Cmd + `f` from Tab + `f`. Karabiner sent a spare key for each
combination instead. Those had nearly run out, some are taken by macOS, and the
rest made Tab + a keypad key do something unexpected.

## How it works

- **Karabiner** sends the AeroSpace command itself, as `{"run": "swap left"}`,
  with `send_user_command` (Karabiner 16 or later). No key is sent.
- **The relay**, `aerospace-relay`, is a small Python program that launchd keeps
  running. It runs each command with `aerospace eval`, one at a time, in order.
- **The shortcuts** are all in `modules/aspects/_window-actions.nix`, for
  Karabiner and the shortcut search to read.

Every Tab + thumb shortcut works this way. Plain Tab shortcuts and Tab + `g`
remain AeroSpace bindings, so they work without the relay. Tab + `/` does too,
and keeps a spare key, F20: AeroSpace only opens apps from its config.

## When something fails

- The relay stops: thumb shortcuts do nothing until launchd restarts it.
- AeroSpace isn't running, or takes over 5 seconds: the command is dropped, not
  saved for later.
- Errors go to `~/Library/Logs/aerospace-relay.log`.

## Approaches considered

- **`send_user_command` and a relay (chosen).** No limit on shortcuts, at the
  cost of one more program.
- **A relay that talks to AeroSpace's socket.** Built first. About as fast, but
  more code, and AeroSpace 0.21 broke every program that did this. The
  `aerospace` command always matches the app, as both come from one package.
- **`shell_command` running `aerospace eval`.** Nothing to keep running, but
  Karabiner stops a command that is still running when the next one starts.
- **Two keys in a row,** the first switching AeroSpace's mode. The second could
  arrive too early and reach the app instead.
