{
  lib,
  inputs,
  ...
}: {
  den.aspects.zellij = {
    homeManager = {pkgs, ...}: {
      home.shellAliases = {
        zj = "zellij";
      };

      programs.zellij = {
        enable = true;

        settings = {
          theme = "rose-pine";
          theme_dark = "rose-pine";
          theme_light = "rose-pine-dawn";
          keybinds._props.preset = "unlock-first";
          keybinds._props.unlock = "Alt m";
          terminal = {
            font = "BlexMono Nerd Font Mono";
            font_size = 16;
            line_height = 1.1;
          };
          ui.pane_frames.rounded_corners = true;
          default_shell = lib.getExe pkgs.nushell;
        };

        themes =
          ["rose-pine" "rose-pine-dawn"]
          |> map (name:
            lib.nameValuePair name (
              (inputs.rose-pine-zellij.outPath
                + "/dist/${name}.kdl")
              |> builtins.readFile
            ))
          |> lib.listToAttrs;
      };
    };
  };
}
