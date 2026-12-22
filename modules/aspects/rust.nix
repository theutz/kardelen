{
  den.aspects.rust = {
    # Flake-pinned stable Rust as the global default (what brew's `rust`
    # shipped). Per-project versions come from devshells, not rustup.
    homeManager = {pkgs, ...}: {
      home.packages = with pkgs; [
        # keep-sorted start
        cargo
        clippy
        rustc
        rustfmt
        # keep-sorted end
      ];
    };
  };
}
