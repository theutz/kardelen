{
  inputs,
  rose-pine,
  ...
}: {
  den.aspects.tuicr = {
    homeManager = {
      inputs',
      pkgs,
      lib,
      ...
    }: let
      tmThemes = "${inputs.rose-pine-tm-theme}/dist";

      # Dawn colors strings with `gold` (#ea9d34), ~2:1 contrast on any light
      # background. Darken only the String scope to #945c0f (same hue, >=4.5:1
      # on base and the diff add/del/cursor backgrounds). Numbers and constants
      # keep upstream gold.
      dawnSyntax = let
        upstream = builtins.readFile "${tmThemes}/rose-pine-dawn.tmTheme";
        stringScope = color: ''
          <string>string, punctuation.definition.string</string>
                <key>settings</key>
                <dict>
                  <key>foreground</key>
                  <string>${color}</string>'';
        patched = builtins.replaceStrings [(stringScope "#ea9d34")] [(stringScope "#945c0f")] upstream;
      in
        assert lib.assertMsg (patched != upstream) "rose-pine-dawn.tmTheme: String scope not found; update tuicr patch";
          pkgs.writeText "rose-pine-dawn-readable-strings.tmTheme" patched;

      # Build a tuicr local theme from a Rosé Pine variant palette, paired
      # with a Rosé Pine syntax (.tmTheme) for diff highlighting.
      # `focused` names the accent for the focused panel's border and title.
      mkTheme = {
        variant,
        focused,
        syntaxTheme,
      }: let
        c = rose-pine.${variant}.hex;
      in
        (pkgs.formats.toml {}).generate "tuicr-rose-pine-${variant}.toml" {
          panel_bg = c.base;
          bg_highlight = c.highlight_med;
          fg_primary = c.text;
          fg_secondary = c.subtle;
          fg_dim = c.muted;

          diff_add = c.foam;
          diff_add_bg = c.foam_10;
          diff_del = c.love;
          diff_del_bg = c.love_10;
          diff_context = c.text;
          diff_hunk_header = c.iris;
          expanded_context_fg = c.muted;

          syntax_add_bg = c.foam_10;
          syntax_del_bg = c.love_10;
          syntax_theme = "${syntaxTheme}";

          file_added = c.foam;
          file_modified = c.rose;
          file_deleted = c.love;
          file_renamed = c.iris;

          reviewed = c.foam;
          pending = c.gold;

          comment_note = c.foam;
          comment_suggestion = c.iris;
          comment_issue = c.love;
          comment_praise = c.pine;

          # Panel titles are drawn in the border color, so both need text-level
          # contrast. Unfocused uses `subtle` (5.5:1 main, 4.0:1 dawn); the
          # focused accent differs in hue so focus stays obvious: iris on main
          # (8.4:1), pine on dawn (5.6:1; dawn's iris is only 3.5:1).
          border_focused = c.${focused};
          border_unfocused = c.subtle;
          status_bar_bg = c.surface;
          cursor_color = c.gold;
          cursor_line_bg = c.highlight_low;
          branch_name = c.iris;
          help_indicator = c.muted;

          message_info_fg = c.base;
          message_info_bg = c.foam;
          message_warning_fg = c.base;
          message_warning_bg = c.gold;
          message_error_fg = c.base;
          message_error_bg = c.love;
          update_badge_fg = c.base;
          update_badge_bg = c.gold;

          mode_fg = c.base;
          mode_bg = c.rose;
        };
    in {
      programs.tuicr = {
        enable = true;
        package = inputs'.llm-agents.packages.tuicr;
        themes = {
          rose-pine = mkTheme {
            variant = "main";
            focused = "iris";
            syntaxTheme = "${tmThemes}/rose-pine.tmTheme";
          };
          rose-pine-dawn = mkTheme {
            variant = "dawn";
            focused = "pine";
            syntaxTheme = dawnSyntax;
          };
        };
        settings = {
          theme_dark = "rose-pine";
          theme_light = "rose-pine-dawn";
          # Comments are read back via `tuicr review comments`, not the
          # clipboard, so `:wq`/`:x` just save and quit.
          copy_on_quit = "never";
        };
      };
    };
  };
}
