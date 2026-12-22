{
  den.aspects.vivid = {
    homeManager = {
      pkgs,
      lib,
      config,
      ...
    }: let
      # Exit 0 when the desktop is in dark mode. macOS: the global appearance.
      # Linux: the GNOME color-scheme key, which GNOME sets and Noctalia keeps in
      # sync with its own dark mode (`sync_color_scheme`, on by default).
      # Unset or unreadable counts as light.
      isDark =
        if pkgs.stdenv.hostPlatform.isDarwin
        then ''[ "$(/usr/bin/defaults read -g AppleInterfaceStyle 2>/dev/null)" = Dark ]''
        else ''gsettings get org.gnome.desktop.interface color-scheme 2>/dev/null | grep -q dark'';

      # Prints LS_COLORS for the current appearance: Rosé Pine when dark, Rosé
      # Pine Dawn when light (dark themes' pale text vanishes on Dawn). Shells
      # pick the colors at startup, so open a new shell after switching.
      lsColors = pkgs.writeShellApplication {
        name = "ls-colors";
        runtimeInputs =
          [config.programs.vivid.package]
          # gsettings isn't on PATH by default on NixOS; bring glib's.
          ++ lib.optional pkgs.stdenv.hostPlatform.isLinux pkgs.glib;
        text = ''
          theme=rose-pine-dawn
          if ${isDark}; then
            theme=rose-pine
          fi
          exec vivid generate "$theme"
        '';
      };
      cmd = lib.getExe lsColors;
    in {
      programs.vivid = {
        enable = true;
        # The built-in integrations generate one fixed theme; ours follows the
        # appearance instead. vivid ships both Rosé Pine themes built in.
        enableBashIntegration = false;
        enableFishIntegration = false;
        enableNushellIntegration = false;
        enableZshIntegration = false;
      };

      home.packages = [lsColors];

      programs.bash.initExtra = ''
        export LS_COLORS="$(${cmd})"
      '';
      programs.zsh.initContent = ''
        export LS_COLORS="$(${cmd})"
      '';
      programs.fish.interactiveShellInit = ''
        set -gx LS_COLORS (${cmd})
      '';
      programs.nushell.extraEnv = ''
        $env.LS_COLORS = (^${cmd})
      '';
    };
  };
}
