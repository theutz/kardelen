{
  perSystem = {pkgs, ...}: {
    devShells.default = pkgs.mkShell {
      NH_FLAKE = ".";

      nativeBuildInputs = with pkgs; [
        nh
        rom
        watchexec
        nushell
        flake-edit
      ];
    };
  };
}
