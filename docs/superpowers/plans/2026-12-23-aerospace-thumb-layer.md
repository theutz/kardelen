# AeroSpace Thumb Layer Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** While Tab is held, `hjkl` focuses, moves, swaps or joins windows depending on the left thumb, and Tab + `/` searches every shortcut.

**Architecture:** One data file defines directions and actions. Karabiner generates rules from it that turn thumb combinations into Hyper + a spare key; AeroSpace generates bindings for the same keys. AeroSpace's main bindings carry descriptions, which also feed the key search.

**Tech Stack:** Nix (den aspects, Home Manager), Karabiner-Elements 17, AeroSpace 0.21.3, fzf, Ghostty.

**Spec:** `docs/superpowers/specs/2026-12-23-aerospace-thumb-layer-design.md`

## Global Constraints

- Every AeroSpace main-mode binding keeps all four modifiers (`ctrl-alt-cmd-shift-`).
- Holding Tab stays Hyper; tapping Tab stays Tab.
- Cmd and Option behave normally when Tab is not held. Cmd+Tab app switching keeps working.
- Thumb keys work whether pressed before or after Tab.
- Moving past a screen edge behaves as it does today.
- Tab + `q` and the other Tab shortcuts do not change.
- One jj change per task. The user runs or approves each `nh home switch`. Nothing is pushed without being asked.

## Decisions

| Action | Thumb | hint | AeroSpace keys (h j k l) | Karabiner key codes |
| --- | --- | --- | --- | --- |
| move | Cmd | Move | `left down up right` | `left_arrow down_arrow up_arrow right_arrow` |
| swap | Cmd + Option | Swap | `keypad1`–`keypad4` | `keypad_1`–`keypad_4` |
| join | Option | Join | `keypad5`–`keypad8` | `keypad_5`–`keypad_8` |

- Arrows for move mean Tab + a real arrow key also moves windows.
- Only the left Cmd and left Option keys are thumb keys.
- Releasing one of two held thumb keys clears the hint, though the other action still works.

## Review Focus

- Option pressed on its own, or with letters in the terminal: still a normal Option (Task 1).
- Switching from Cmd to Cmd + Option while Tab stays down: swap, not move (Task 1).
- Tab released while a thumb key is still down: the hint disappears and no action sticks (Task 1).
- A shortcut added without a description: evaluation fails instead of the search silently omitting it (Task 3).
- Tab + `/` pressed while the search is already open: a second harmless window; Esc closes each (Task 3).

---

### Task 1: Move, swap and join from the thumb

Replaces the move test, in the existing change `lmmrkpuo`.

**Files:**
- Create: `modules/aspects/_window-actions.nix` (the `_` keeps import-tree from loading it as a module)
- Modify: `modules/aspects/karabiner.nix`, `modules/aspects/aerospace.nix`

**Interfaces:**
- Produces: `import ./_window-actions.nix`, a plain attrset:
  - `directions = { h = "left"; j = "down"; k = "up"; l = "right"; }`
  - `actions.<move|swap|join> = { cmd : bool; opt : bool; hint : string; aerospace : { h, j, k, l : string }; karabiner : { h, j, k, l : string }; }` with the values in Decisions

- [ ] **Step 1: Write the check** as `$TMPDIR/check.sh`, and run it. Expected: FAIL.

```bash
H='.#homeConfigurations."theutz@kocaeli".config'
nix eval --json "$H.programs.aerospace.settings.mode.main.binding" > "$TMPDIR/main.json"
nix eval --json "$H.mutableConfig.\"karabiner/karabiner.json\".settings" \
  | jq '{title:"t",rules:.profiles[0].complex_modifications.rules}' > "$TMPDIR/k.json"
set -e
P=ctrl-alt-cmd-shift-
jq -e --arg p $P 'keys | all(startswith($p))' "$TMPDIR/main.json"
jq -e --arg p $P '.[$p+"keypad1"] == "swap left" and .[$p+"keypad8"] == "join-with right"' "$TMPDIR/main.json"
jq -e --arg p $P '[.[$p+"left",$p+"down",$p+"up",$p+"right"]] | all(tostring | contains("move "))' "$TMPDIR/main.json"
jq -e --arg p $P 'has($p+"w") or has($p+"a") or has($p+"s") or has($p+"d") | not' "$TMPDIR/main.json"
# Three actions, four directions.
jq -e '[.rules[].manipulators[] | select(.from.key_code | IN("h","j","k","l"))] | length == 12' "$TMPDIR/k.json"
/Applications/Karabiner-Elements.app/Contents/Helpers/karabiner_cli --lint-complex-modifications "$TMPDIR/k.json"
```

- [ ] **Step 2: Create `_window-actions.nix`** with the values above.
- [ ] **Step 3: Generate the Karabiner rules** from it, replacing the test rule. Variables: `hyper_held`, `thumb_cmd`, `thumb_opt`.
  - Each `hjkl` rule requires `hyper_held` and the exact state of *both* thumb variables, and sends the action's key with all four modifiers.
  - Each thumb key has a pass-through rule when `hyper_held` is unset and a swallowing rule when it is set, as the move test does for Cmd.
  - The hint uses `set_notification_message` with id `aerospace-action`. It is set when a thumb key goes down with Tab held, and when Tab becomes held with a thumb key already down, so the Tab rule needs one variant per thumb state. Tab or thumb release sets it to `""`.
  - In `to_if_held_down`, the Hyper event stays last.
- [ ] **Step 4: Generate the AeroSpace main bindings.** Move reuses today's four `wasd` commands unchanged, now on the arrow keys. Swap is `swap <direction>`; join is `join-with <direction>`. Delete the `wasd` bindings.
- [ ] **Step 5: Run the check.** Expected: every line `true`, then `ok`.
- [ ] **Step 6: Switch, then the user tests:** each action in all four directions; thumb before and after Tab; Cmd to Cmd + Option without releasing Tab; Tab released first; Cmd+Tab; Option + a letter in the terminal; the hint text. Also run `aerospace reload-config --dry-run`; expected: no errors.
- [ ] **Step 7: Describe the change** as `feat(aerospace): pick window actions with the left thumb`.

### Task 2: Lock mode uses the same scheme

**Files:** Modify: `modules/aspects/aerospace.nix` (`mode.lock.binding`)

**Interfaces:** Consumes `directions` and `actions` from Task 1, plus its move commands.

- [ ] **Step 1: Check, expected FAIL:** in `mode.lock.binding`, `cmd-h` contains `move left`, `alt-h` is `join-with left`, `cmd-alt-h` is `swap left`; `w`, `a`, `s`, `d`, `shift-h` and all `ctrl-alt-cmd-shift-{w,a,s,d}` are absent; `h`, `f`, `b`, `esc` and `semicolon` are unchanged.
- [ ] **Step 2: Replace** the `wasd`, Hyper + `wasd`, `cmd-hjkl` and `shift-hjkl` bindings with ones generated from `actions`, using `cmd-`, `alt-` and `cmd-alt-` prefixes.
- [ ] **Step 3: Run the check.** Expected: PASS.
- [ ] **Step 4: Switch, then the user tests** Tab + `g`, each action, and Esc to leave.
- [ ] **Step 5: Describe** as `feat(aerospace): use the thumb scheme in lock mode`.

### Task 3: Search every shortcut with Tab + /

**Files:** Modify: `modules/aspects/aerospace.nix`

**Interfaces:** Produces main bindings declared as `{ run : string or list; desc : string; }` by key, and a package `aerospace-keys`.

- [ ] **Step 1: Check, expected FAIL:** the generated `mode.main.binding` from Task 1 is otherwise unchanged and gains `ctrl-alt-cmd-shift-slash`; the search's list has one row per binding below.
- [ ] **Step 2: Add descriptions** to every main binding, so `desc` is required by evaluation. Build `mode.main.binding` from `run`, and the list from `desc`.
  - Rows read `Tab + <key>` and the description. `hjkl` for each action is one row per direction, shown by what is pressed (`Tab + Cmd + h`), never the spare key.
  - Add rows for Tab + `q` then a letter (go there) and Shift + letter (send the window there).
- [ ] **Step 3: Write `aerospace-keys`** with `pkgs.writeShellApplication`: fzf over that list, with no preview. Enter and Esc both just close it.
- [ ] **Step 4: Bind `slash`** to open it in Ghostty titled `aerospace-keys`, the way `t` opens tuxedo, and add an `on-window-detected` rule that floats that title.
- [ ] **Step 5: Run the check.** Expected: PASS. Pipe the list through `fzf --filter monitor`; expected: the monitor shortcuts.
- [ ] **Step 6: Switch, then the user tests** Tab + `/`: it floats, filters as they type, and closes on Esc.
- [ ] **Step 7: Describe** as `feat(aerospace): search shortcuts with tab + slash`.
