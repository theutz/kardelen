{
  inputs,
  lib,
  ...
}: {
  _module.args.rose-pine =
    ["main" "moon" "dawn"]
    |> map (name: {
      inherit name;
      value = let
        slug =
          if (name == "main")
          then "rose_pine"
          else "rose_pine_${name}";
      in rec {
        hex =
          inputs.rose-pine-helix.outPath
          + "/${slug}.toml"
          |> builtins.readFile
          |> builtins.fromTOML
          |> lib.getAttr "palette";

        bare =
          hex
          |> lib.mapAttrs (
            _: builtins.replaceStrings ["#"] [""]
          );

        argb =
          bare
          |> lib.mapAttrs (
            _: rgb: a: "0x${a}${rgb}"
          );
      };
    })
    |> lib.listToAttrs
    |> (x:
      x
      // {
        __functor = self: theme: format: color:
          self.${theme}.${format}.${color};
      });
}
