{den, ...}: {
  den.homes."theutz@kocaeli" = {
    system = "aarch64-darwin";
    includes = [
      # keep-sorted start
      den.aspects.aerospace
      den.aspects.bash
      den.aspects.bat
      den.aspects.claude-code
      den.aspects.direnv
      den.aspects.finicky
      den.aspects.fish
      den.aspects.fzf
      den.aspects.gh
      den.aspects.ghostty
      den.aspects.git
      den.aspects.jankyborders
      den.aspects.jujutsu
      den.aspects.lazygit
      den.aspects.neovim
      den.aspects.nix-index
      den.aspects.nushell
      den.aspects.ripgrep
      den.aspects.spotify-player
      den.aspects.starship
      den.aspects.tuicr
      den.aspects.tuxedo
      den.aspects.yazi
      den.aspects.zellij
      den.aspects.zoxide
      den.aspects.zsh
      # keep-sorted end
    ];
  };
}
