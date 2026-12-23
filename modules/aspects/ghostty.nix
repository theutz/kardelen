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
        # From nixpkgs, not the Homebrew cask, so a fresh machine has its
        # terminal before Homebrew is installed. The bundle passes codesign;
        # the microphone (TCC) prompt only needs a process launched from the
        # current Ghostty: restart Zellij servers started from an older copy.
        package = pkgs.ghostty-bin;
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
