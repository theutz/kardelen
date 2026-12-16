{lib, ...}: {
  den.aspects.homebrew = {
    darwin = {
      environment.systemPath = lib.mkAfter [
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
          "glow"
          "go"
          "hivemind"
          "hut"
          "jq"
          "just"
          "lazydocker"
          "lazygit"
          "python@3.15"
          "linode-cli"
          "mtr"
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
          "tealdeer"
          "tree-sitter-cli"
          "tuicr"
          "tuxedo"
          "unzip"
          "vivid"
          "wget"
          "zimfw"
          "zoxide"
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
          "element"
          "etcher"
          "fastmail"
          "figma"
          "finicky"
          "google-chrome"
          "karabiner-elements"
          "marked-app"
          "obsidian"
          "raycast"
          "signal"
          "slack"
          "snowhush"
          "spotify"
          "syncthing-app"
          "tailscale-app"
          "timing"
          "vivaldi"
          "whatsapp"
        ];
      };
    };
  };
}
