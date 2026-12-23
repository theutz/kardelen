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
        ];

        brews = [
          "dark-mode"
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
          "ghostty"
          "google-chrome"
          "karabiner-elements"
          "marked-app"
          "obsidian"
          "raycast"
          "signal"
          "slack"
          "snowhush"
          "spotify"
          "tailscale-app"
          "timing"
          "vivaldi"
          "whatsapp"
        ];
      };
    };
  };
}
