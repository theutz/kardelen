{den, ...}: {
  den.homes."theutz@kocaeli" = {
    system = "aarch64-darwin";
    includes = [
      den.aspects.zellij
      den.aspects.neovim
      den.aspects.yazi
      den.aspects.direnv
      den.aspects.ghostty
      den.aspects.nix-index
      den.aspects.bash
      den.aspects.fish
      den.aspects.nushell
      den.aspects.zsh
      den.aspects.jankyborders
      den.aspects.aerospace
      den.aspects.starship
      den.aspects.git
      den.aspects.jujutsu
      den.aspects.zoxide
      den.aspects.finicky
    ];
  };
}
