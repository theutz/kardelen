# Sending windows and workspaces away

Status: approved 2026-12-23.

## Why

Most moves to another workspace are to get a window out of the way for a
moment; some are to group it with others. Sometimes you want to follow the
window and sometimes not. Today every such key takes you along
with the window, the keys follow no pattern, and one of them needs Shift.

## Keys

The thumb picks what goes, as it already does for `hjkl`.

| Tab + thumb  | `]` / `[` (next / previous monitor) | `n` / `p` (next / previous workspace in use), `f` / `b` (the same, even if empty) |
| ------------ | ----------------------------------- | --------------------------------------------------------------------------------- |
| none         | you go                              | you go                                |
| Cmd          | the window goes, you follow         | the window goes, you follow           |
| Option       | the window goes, you stay           | the window goes, you stay             |
| Cmd + Option | the whole workspace goes, with you  | not used                              |

- Tab + `g` (it was `q`), then Cmd + a letter or number, sends the window to that workspace
  and you follow; Option + the letter sends it and you stay. These replace
  Shift. The key alone still takes you there. Tab can stay held throughout, or
  be released after `g`.
- Workspaces 1 and 9 are no longer pinned to a monitor.
- Removed: Tab + `m`, Tab + `\` and Tab + `q` then Shift + letter.

Sending with `f` and `b` was added after trying it: `n` and `p` alone could not
reach an empty workspace.

Unchanged: Tab + Cmd + `hjkl` still takes you along at a screen edge, `n` and
`p` skip empty workspaces, and `b` and `f` include them.

## Left to the builder

- How the combinations reach AeroSpace: at first as spare keys, now through the
  relay in `2026-12-23-aerospace-relay-design.md`.
- Combinations not in the table act as if no thumb key were held.
- The hints appear before the second key, so each names both meanings: Cmd
  "Move", Option "Join / Send away", Cmd + Option "Swap / Workspace".
- The startup rule that puts workspaces 6-9, M, S and O on the second monitor
  stays; they can be moved afterwards.
- The shortcut search lists the new keys.

## Approaches considered

- **Cmd follows, Option stays (chosen).** Following is what the user expects to
  want by default, and Cmd + `hjkl` already follows.
- **Cmd stays, Option follows.** Designed first, swapped by the user.
- **Cmd only,** then the same key without Cmd to follow. Two presses for
  something the user does regularly.
- **A shelf** with its own keys to stash and fetch windows. Rejected by the
  user as too convoluted.
- **Workspaces on `[`, monitors on `]`.** One key can only go one way through
  the workspaces, so `n` and `p` were chosen instead.
