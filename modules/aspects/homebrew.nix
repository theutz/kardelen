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
          "btop"
          "php"
          "composer"
          "dark-mode"
          "dotnet"
          "go"
          "python@3.15"
          "mtr"
          "node"
          "ruby"
          "rust"
          "zimfw"
          {
            name = "acsandmann/tap/rift";
            trusted = true;
          }
          {
            name = "erickochen/purple/purple";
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
          "cleanshot"
          "dash"
          "docker-desktop"
          "element"
          "etcher"
          "fastmail"
          "figma"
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
