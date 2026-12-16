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
        zmx
        jujutsu
        jjui
        pkgs.local.kocaeli
        pkgs.local.theutz
        pkgs.local."theutz@kocaeli"
      ];
    };
  };
}
