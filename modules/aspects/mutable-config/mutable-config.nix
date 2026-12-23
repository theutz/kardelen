{
  # Config files the app itself writes (TUI toggles, saved state), where only
  # some keys should be declared in Nix. The file stays a regular, writable
  # file outside the repo; on every switch the keys in `settings` are written
  # into it and everything else is left as the app saved it.
  den.aspects.mutable-config = {
    homeManager = {
      config,
      lib,
      pkgs,
      ...
    }: let
      cfg = config.mutableConfig;
      tomlFormat = pkgs.formats.toml {};

      merge = pkgs.writers.writeNu "mutable-config-merge" (builtins.readFile ./merge.nu);

      # Formats `merge` has a subcommand for.
      formats = ["btop" "json" "toml"];

      # One activation line per file:
      # `run <merge> <format> <target> <pinned.json> <label> [<matchBy>]`.
      mergeCommand = name: file: let
        format = file.format;
        target = lib.escapeShellArg "${config.xdg.configHome}/${name}";
        pinned = pkgs.writeText "mutable-config-pinned.json" (builtins.toJSON file.settings);
        label = lib.escapeShellArg name;
        matchBy = lib.optionalString (file.matchBy != null) " ${lib.escapeShellArg file.matchBy}";
      in "run ${merge} ${format} ${target} ${pinned} ${label}${matchBy}";
    in {
      options.mutableConfig = lib.mkOption {
        default = {};
        description = ''
          App-owned config files under $XDG_CONFIG_HOME with Nix-pinned keys.
          Attribute names are paths relative to xdg.configHome.
        '';
        type = lib.types.attrsOf (lib.types.submodule {
          options = {
            format = lib.mkOption {
              type = lib.types.enum formats;
              default = "toml";
              description = "File format, selecting the merge strategy.";
            };
            settings = lib.mkOption {
              type = tomlFormat.type;
              default = {};
              description = "Keys to pin; reset to these values on every switch.";
            };
            matchBy = lib.mkOption {
              type = lib.types.nullOr lib.types.str;
              default = null;
              example = "name";
              description = ''
                json only: merge pinned lists of records item by item, matching
                items on this key, instead of replacing the whole list.
              '';
            };
          };
        });
      };

      config = lib.mkIf (cfg != {}) {
        home.activation.mutableConfig =
          lib.hm.dag.entryAfter ["linkGeneration"]
          (lib.concatStringsSep "\n" (lib.mapAttrsToList mergeCommand cfg));
      };
    };
  };
}
