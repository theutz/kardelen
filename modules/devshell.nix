{
  perSystem = {pkgs, ...}: {
    devShells.default = pkgs.mkShell {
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
