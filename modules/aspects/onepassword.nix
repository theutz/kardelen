{
  den.aspects.onepassword = {
    # The 1Password app stays a Homebrew cask (see homebrew.nix): its browser
    # integration needs it in /Applications. nix-darwin copies the signed `op`
    # binary to /usr/local/bin (not a store symlink), as the app's CLI
    # integration requires.
    darwin = {lib, ...}: {
      programs._1password.enable = true;

      # `op` is unfree; allow it by name rather than all unfree packages.
      nixpkgs.config.allowUnfreePredicate = pkg:
        builtins.elem (lib.getName pkg) ["1password-cli"];
    };
  };
}
