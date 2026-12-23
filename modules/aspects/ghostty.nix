{
  den.aspects.ghostty = {
    os = {pkgs, ...}: {
      fonts.packages = with pkgs; [
        nerd-fonts.blex-mono
      ];
    };

    homeManager = {
      pkgs,
      lib,
      config,
      ...
    }: {
      programs.ghostty = {
        enable = true;
        # On darwin the app comes from the Homebrew cask (see homebrew.nix):
        # nixpkgs' ghostty-bin bundle fails `codesign --verify` ("code or
        # signature have been modified"), so macOS never grants it the
        # microphone (TCC). Home Manager only writes the config there, and no
        # second Ghostty.app lands in ~/Applications/Home Manager Apps.
        package =
          if pkgs.stdenv.hostPlatform.isDarwin
          then null
          else pkgs.ghostty-bin;
        settings = {
          font-family = "BlexMono Nerd Font Propo";
          font-size = 16;
          theme = "light:Rose Pine Dawn,dark:Rose Pine";
          mouse-hide-while-typing = true;
          background-opacity = 0.95;
          background-blur = true;
          command = "${lib.getExe pkgs.zsh} -cl '${lib.getExe pkgs.nushell}'";
          notify-on-command-finish = "unfocused";
          link-url = true;
          link-previews = true;
          window-title-font-family = "BlexMono Nerd Font Propo";
          quit-after-last-window-closed = true;
          macos-option-as-alt = "left";
          macos-window-shadow = false;
          desktop-notifications = true;
          progress-style = true;
          auto-update = "off";
        };
      };
    };
  };
}
