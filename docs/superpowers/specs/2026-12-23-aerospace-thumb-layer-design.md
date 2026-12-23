# AeroSpace thumb layer: design

Status: approved 2026-12-23. The Karabiner move test passed the same day.
The spare keys below were later replaced by `2026-12-23-aerospace-relay-design.md`.

## Why

Focus, move, swap and join should all be available at any moment. Today there
are not enough meaningful keys: move uses `wasd`, while swap and join only
exist in lock mode. Shift is hard to reach while holding Tab.

## Layout

`hjkl` always means direction. The left thumb picks the action.

| Hold Tab, then          | Action |
| ----------------------- | ------ |
| `hjkl`                  | focus  |
| Cmd + `hjkl`            | move   |
| Option + `hjkl`         | join   |
| Cmd + Option + `hjkl`   | swap   |
| `/`                     | search all keys |

## Constraints

- Every AeroSpace main-mode binding keeps all four modifiers
  (Ctrl+Option+Cmd+Shift), so none clash with macOS or terminal shortcuts.
- Holding Tab stays Hyper, remapped by Karabiner. Tapping Tab stays Tab.
- Cmd and Option behave normally when Tab is not held.
- Cmd+Tab app switching keeps working.

## How it works

- **Karabiner:** while Tab is held, a variable records it. Cmd and Option then
  set variables of their own, and `hjkl` is sent as Hyper plus a different
  spare key for each action. The rules are generated from Nix. An on-screen
  hint names the action while a thumb key is held.
- **AeroSpace:** binds those Hyper + spare-key shortcuts. The `wasd` moves go
  away. Moving past a screen edge behaves as it does today.
- **Lock mode:** removed. With every action on the thumb it is not needed, and
  Tab + `g` becomes free.
- **Key search:** Tab + `/` opens a floating window with a searchable list of
  keys and plain descriptions, generated from the same Nix data as the
  bindings.

Tab + `q` for workspaces and the other Tab shortcuts do not change.

## Approaches considered

- **Karabiner translates thumb combinations (proposed).** All four actions are
  always available and there are no clashes. Costs about a dozen extra rules.
- **Tab sends only Ctrl+Shift.** Simpler, but AeroSpace would capture real
  Ctrl+Shift shortcuts in every app. Rejected by the user.
- **Tab + Cmd to move, plus a one-shot arrange mode.** Swap and join would
  still need an extra key first.

## Build order

1. Karabiner only: Tab + Cmd + `hjkl` sends the existing Hyper + `wasd` move
   shortcuts. Try it by hand, including Cmd+Tab. Stop and rethink if it fails.
2. Choose spare keys that both Karabiner and AeroSpace accept.
3. Add swap and join, then the on-screen hint, and remove lock mode.
4. Add the key search.

## Findings from the move test

- A variable set from Karabiner's held-key event works with this Tab setup,
  and Cmd+Tab still switches apps.
- Thumb keys must work whether pressed before or after Tab.
- Karabiner accepts arrow keys and F13-F20 as spare keys. The plan uses arrow
  and keypad keys.
