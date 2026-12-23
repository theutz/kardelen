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
            name = "neurosnap/tap";
            trusted = true;
          }
        ];

        brews = [
          "dark-mode"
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
