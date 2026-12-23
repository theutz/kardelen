<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/snowdrops-dark.svg">
  <img alt="Kardelen, a drop of nix: snowdrops growing through snow" src="docs/images/snowdrops-light.svg">
</picture>

*Kardelen* is Turkish for snowdrop, the small white flower that comes up through
the snow. It's also the flake that sets up my Mac: apps, shells, editor, themes
and far too many keyboard shortcuts.

It's a personal setup, so it changes whenever I do. Borrow anything you like.

## What's growing here

- **Desktop:** [AeroSpace](https://github.com/nikitabobko/AeroSpace) for tiling,
  [Karabiner](https://karabiner-elements.pqrs.org) for the keyboard, and
  [JankyBorders](https://github.com/FelixKratz/JankyBorders) to show which window
  I'm in.
- **Terminal:** [Ghostty](https://ghostty.org), [Zellij](https://zellij.dev),
  [Nushell](https://www.nushell.sh) and [Starship](https://starship.rs).
- **Editor:** *kalem* ("pen"), my own Neovim, built with
  [nvf](https://github.com/notashelf/nvf).
- **Version control:** [Jujutsu](https://github.com/jj-vcs/jj), with Git
  underneath.
- **Colours:** [Rosé Pine](https://rosepinetheme.com) wherever it fits, Dawn by
  day.

## Hold Tab

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/keys-dark.svg">
  <img alt="Keyboard with the window keys highlighted" src="docs/images/keys-light.svg">
</picture>

Tap Tab and it's Tab. Hold it and the whole keyboard manages windows, with the
left thumb deciding what moves:

| Thumb        | `h` `j` `k` `l` | `[` `]` `n` `p`, or `g` and a workspace |
| ------------ | --------------- | --------------------------------------- |
| nothing      | focus           | go there                                |
| Cmd          | move            | take the window along                   |
| Option       | join            | send the window, stay here              |
| Cmd + Option | swap            | take the whole workspace (`[` `]` only) |

Forgotten one? Tab + `/` searches them all.

## How it's planted

Each tool gets one file in [`modules/aspects`](modules/aspects), and
[den](https://github.com/denful/den) puts them together into a machine and a home.

```text
modules/
├── aspects/            one file per tool
├── flake/              the plumbing
├── kocaeli.nix         the Mac
└── theutz@kocaeli.nix  me, on the Mac
packages/
└── kalem/              Neovim
```

After a change, from the repo:

```sh
nh home switch     # my apps and settings
nh darwin switch   # the Mac itself
```
