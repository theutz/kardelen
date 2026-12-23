# Zellij session picker: more information

Status: approved 2026-12-23

## Intent

`zs` (Alt m, o, s) lists bare session names. Show what `zellij ls` knows about
each session, in a nushell `tui` table instead of `input list`.

## Goals

- Show session name, state (live or exited), and time since creation.
- Keep the fast path: open, type, Enter.

## Non-goals

- Tabs, directories, or a preview pane. These need Zellij's internal cache
  files. A preview can be added later without rework.
- Changes to the key binding or to `za`.

## Approaches

- **A. Table only (picked).** Small change that depends only on `zellij ls`
  output.
- **B. Table plus preview pane.** Tells old sessions apart better, but relies
  on a cache format that may change between Zellij versions.

## Design

- **Parse:** `zellij list-sessions --no-formatting --reverse`, newest first.
  Each line becomes `{session, state, created}`. The age keeps its two biggest
  units (`2days 4h`). The current session is hidden.
- **Screen:** a fuzzy search box, focused at open and matching session names
  only, above the table.
- **Keys:** type and Enter picks the top match. Tab moves to the table for
  arrows and `j`/`k`; Enter picks. Esc clears a typed query, then leaves the
  box, then quits.
- **Ranking:** `tui search` filters but does not rank, so `zs` orders matches
  itself: names starting with the query, then containing it, then other fuzzy
  matches, keeping the list order within each.
- **No match:** Enter closes the picker without switching.
- **Unchanged:** the "No other sessions" message, switching inside Zellij, and
  attaching outside it.

Known trade-off: arrow keys do not move the table highlight while the search
box has focus.

## Added after testing: order by activity

- **Order:** most recently active first, so plain Enter goes to the other
  session used last. An `active` column (`2m`, `3h`, `1d 5h`) replaces
  `created`.
- **Source:** `last_used_at` in Zellij's `session_index.sqlite`, which Zellij
  updates on input and on attach or detach. `zellij ls` does not show it.
- **Fallback:** the index is internal to Zellij and may change. If it is
  missing, empty or unreadable, the picker shows `created`, newest first. A
  session missing from the index goes last, with `-`.

This replaces the earlier rule of using only `zellij ls` data.

## Changed after testing: fzf instead of `tui`

- **Why:** Ctrl+j, Ctrl+k and the arrows should move the highlight while you
  type. `tui` key hooks can only replace rows, submit or quit, and `tui search`
  neither ranks matches nor passes arrows on.
- **Now:** `zs` pipes the same rows to `fzf`, which matches names only and ranks
  them. Equal matches keep activity order. Esc closes the picker at once.
- **Considered:** rotating the `tui` rows under a fixed highlight (odd to look
  at, more code), and `input list --fuzzy` (no Ctrl+j; Ctrl+k deletes text).

This replaces the Screen, Keys and Ranking parts above, and the known
trade-off.

## Checks

- Run the parser on live, exited, and current lines.
- Match names with `fzf --filter`, and replay keys in a terminal.
- Build the configuration. The user tries a real switch after activating.
