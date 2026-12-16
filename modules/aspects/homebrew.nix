{
  den.aspects.homebrew = {
    darwin = {
      environment.systemPath = [
        "/opt/homebrew/bin"
        "/opt/homebrew/sbin"
      ];

      homebrew = {
        enable = true;
        onActivation = {
          # extraFlags = ["--verbose"];
          cleanup = "zap";
        };

        taps = [
          {
            name = "acsandmann/tap";
            trusted = true;
          }
          {
            name = "erickochen/purple";
            trusted = true;
          }
          {
            name = "felixkratz/formulae";
            trusted = true;
          }
          {
            name = "neurosnap/tap";
            trusted = true;
          }
          {
            name = "raine/draftmux";
            trusted = true;
          }
          {
            name = "rose-pine/tap";
            trusted = true;
          }
          {
            name = "tinted-theming/tinted";
            trusted = true;
          }
        ];

        brews = [
          "age"
          "bat"
          "btop"
          "curl"
          "php"
          "composer"
          "dark-mode"
          "doggo"
          "dotnet"
          "fd"
          "fish"
          "fzf"
          "gh"
          "git"
          "glow"
          "go"
          "hivemind"
          "hut"
          "jj"
          "jjui"
          "jq"
          "just"
          "lazydocker"
          "lazygit"
          "python@3.15"
          "linode-cli"
          "mtr"
          "neovim"
          "node"
          "opentofu"
          "overmind"
          "resvg"
          "revdiff"
          "ripgrep"
          "rsync"
          "ruby"
          "rust"
          "sevenzip"
          "sops"
          "spotify_player"
          "starship"
          "stow"
          "tealdeer"
          "tree-sitter-cli"
          "tuicr"
          "tuxedo"
          "unzip"
          "vivid"
          "wget"
          "yazi"
          "zimfw"
          "zoxide"
          "zsh"
          {
            name = "acsandmann/tap/rift";
            trusted = true;
          }
          {
            name = "erickochen/purple/purple";
            trusted = true;
          }
          {
            name = "felixkratz/formulae/borders";
            trusted = true;
          }
          {
            name = "rose-pine/tap/bloom";
            trusted = true;
          }
          {
            name = "tinted-theming/tinted/tinty";
            trusted = true;
          }
        ];
        casks = [
          "1password"
          "1password-cli"
          "claude-code"
          "cleanshot"
          "dash"
          "docker-desktop"
          {
            name = "raine/draftmux/draftmux";
            trusted = true;
          }
          "element"
          "etcher"
          "fastmail"
          "figma"
          "finicky"
          "ghostty"
          "google-chrome"
          "karabiner-elements"
          "libreoffice"
          "marked-app"
          "neovide-app"
          "obsidian"
          "raycast"
          "setapp"
          "signal"
          "slack"
          "snowhush"
          "spotify"
          "syncthing-app"
          "tailscale-app"
          "timing"
          "vivaldi"
          "whatsapp"
          "zed"
        ];
      };
    };
  };
}
