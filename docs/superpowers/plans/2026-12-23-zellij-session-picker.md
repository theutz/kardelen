# Zellij Session Picker Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** `zs` shows each session's state and age in a searchable `tui` table.

**Architecture:** The `zs` script in `zellij.nix` splits into a parser, a picker
and `main`, so the first two can be sourced and tested without a terminal.

**Tech Stack:** Nix (`writeNuBin`), Nushell 0.117 `tui`, Zellij 0.46.1.

**Spec:** `docs/superpowers/specs/2026-12-23-zellij-session-picker-design.md`

## Global Constraints

- Only `zellij ls` data; no Zellij cache files.
- The key binding and `za` do not change.

## Review Focus

- No sessions at all: Zellij exits 1; `zs` prints "No other sessions", no error.
- Only the current session exists: same message.
- A session name with spaces or parentheses parses whole.
- A session seconds old, with a one-unit age (`5s`), parses.
- Enter with no match closes the picker without switching.
- A newer, looser match must not beat an older, better one: `hom` picks `home`,
  not `cunninghamrec.com`. Found in review; fixed with `rank-sessions`.

### Task 1: one change, `feat(zellij)`

**Files:**
- Modify: `modules/aspects/zellij.nix` (the `zs` script only)
- Test: `test-zs.nu` in the session scratchpad; the repo has no test suite

**Interfaces (Nushell, inside `zs`):**
- `parse-sessions []: list<string> -> table<session, state, created>`; drops the
  current session; `state` is `live` or `exited`
- `picker []: table -> tui`; ids `search` and `sessions`
- `main []`

- [ ] **Step 1: Write the test.** It sources the script passed to it, then asserts:

```nu
let rows = [
  "new [Created 5s ago]"
  "my (odd) name [Created 4h 8m 34s ago]"
  "here [Created 5days 4h 30m 41s ago] (current)"
  "old [Created 2days 4h 11m 38s ago] (EXITED - attach to resurrect)"
] | parse-sessions
assert equal $rows [
  [session, state, created];
  [new, live, "5s"]
  ["my (odd) name", live, "4h 8m"]
  [old, exited, "2days 4h"]
]
assert equal ([] | parse-sessions | length) 0

let t = $rows | picker
def pick [keys] { $t | tui debug --keys $keys | select action selected.session? }
# "type:old,enter"  -> submit, old      "tab,down,enter" -> submit, my (odd) name
# "type:exited,enter" -> submit, null   "esc,esc" -> quit
# "type:old,esc,enter" -> submit, new (Esc cleared the query)
```

- [ ] **Step 2: Run it against the installed `.zs-wrapped`'s source.** Expected:
      FAIL, `parse-sessions` not found.
- [ ] **Step 3: Implement.** `main` runs `zellij list-sessions --no-formatting
      --reverse` through `complete`, so exit 1 means no sessions. The search box is
      `--fuzzy --columns [session] --focus`. A null selection exits 0. Update the
      comment above `zs`.
- [ ] **Step 4: Build** `.#homeConfigurations."theutz@kocaeli".activationPackage` with
      `--no-link` (the darwin system does not contain `zs`), then run the test on the built `.zs-wrapped`. Expected: PASS.
- [ ] **Step 5: Run the built `zs` with stub `zellij` output** for no sessions and
      for only the current one. Expected: "No other sessions", exit 0, both times.
- [ ] **Step 6: Commit** `feat(zellij): show state and age in the session picker`.
- [ ] **Step 7: The user activates and tries a real switch.**
