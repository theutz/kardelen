{den, ...}: {
  den.homes."theutz@kocaeli" = {
    system = "aarch64-darwin";
    includes = [
      # keep-sorted start
      den.aspects.aerospace
      den.aspects.bash
      den.aspects.bat
      den.aspects.btop
      den.aspects.claude-code
      den.aspects.cli-tools
      den.aspects.direnv
      den.aspects.dotnet
      den.aspects.element
      den.aspects.fd
      den.aspects.finicky
      den.aspects.fish
      den.aspects.fzf
      den.aspects.gh
      den.aspects.ghostty
      den.aspects.git
      den.aspects.go
      den.aspects.hut
      den.aspects.jankyborders
      den.aspects.jq
      den.aspects.jujutsu
      den.aspects.karabiner
      den.aspects.lazydocker
      den.aspects.lazygit
      den.aspects.mise
      den.aspects.neovim
      den.aspects.nh
      den.aspects.nix-index
      den.aspects.node
      den.aspects.nushell
      den.aspects.php
      den.aspects.purple
      den.aspects.python
      den.aspects.ripgrep
      den.aspects.ruby
      den.aspects.rust
      den.aspects.sops
      den.aspects.spotify-player
      den.aspects.starship
      den.aspects.syncthing
      den.aspects.tealdeer
      den.aspects.tuicr
      den.aspects.tuxedo
      den.aspects.vivid
      den.aspects.yazi
      den.aspects.zellij
      den.aspects.zoxide
      den.aspects.zsh
      # keep-sorted end
    ];
  };
}
