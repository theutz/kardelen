# Sending Windows and Workspaces Away: Implementation Plan

**Goal:** With Tab held, the left thumb decides whether `[ ] n p` move you, the
window (following it or not) or the whole workspace.

**Spec:** `docs/superpowers/specs/2026-12-23-aerospace-send-windows-design.md`

**Architecture:** `_window-actions.nix` gains `places` (the four keys, by each
program's name for them) and `sends` (one entry per thumb state, with a spare key
per place). Karabiner and AeroSpace both generate from it, as they do for `hjkl`.

Constraints from the thumb-layer plan still apply.

## Task 1: one change, `feat(aerospace)`

| Send | Thumb | prevMonitor | nextMonitor | prevWorkspace | nextWorkspace |
| --- | --- | --- | --- | --- | --- |
| follow | Cmd | `keypad0` | `keypadPlus` | `keypadMinus` | `keypadMultiply` |
| stay | Option | `keypadEnter` | `keypadEqual` | `f16` | `f17` |
| workspace | Cmd + Option | `f18` | `f19` | | |

- [ ] Write the check and watch it fail.
- [ ] Add `places` and `sends`; generate the Karabiner rules, AeroSpace bindings
      and search rows from them; change the hints.
- [ ] Workspace mode: `cmd-<key>` sends and follows, `alt-<key>` sends and stays.
- [ ] Remove `m`, `\`, `shift-<key>` and the pins on workspaces 1 and 9.
- [ ] Run every check and build.

## Task 2: one change, `feat(aerospace)`, added after testing

- [ ] Tab + `g` replaces Tab + `q`, and the key that follows works with Tab held.
      Karabiner tracks this in `picking`, cleared by the choice, Esc or Tab up.

## Review Focus

- Cmd + Option + `n`/`p`: goes to the workspace, as with no thumb key.
- Sending the only window on a workspace and staying: an empty workspace, no error.
- `n`/`p` with one workspace in use: nothing moves.
- Tab released before the letter after Tab + `q`: Cmd and Option are real
  modifiers there, and must reach AeroSpace.
- The search lists every new shortcut and none of the removed ones.
