{
  den.aspects.onepassword = {
    # The 1Password app stays a Homebrew cask (see homebrew.nix): its browser
    # integration needs it in /Applications. nix-darwin installs `op` as a
    # setgid wrapper in /usr/local/bin, which the app's CLI integration requires.
    darwin = {lib, ...}: {
      programs._1password.enable = true;

      # `op` is unfree; allow it by name rather than all unfree packages.
      nixpkgs.config.allowUnfreePredicate = pkg:
        builtins.elem (lib.getName pkg) ["1password-cli"];
    };
  };
}
