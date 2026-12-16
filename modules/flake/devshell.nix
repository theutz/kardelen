{den, ...}: {
  perSystem = {pkgs, ...}: {
    devShells.default = (den.lib.nh.denShell {
        fromFlake = true;
        defaultAction = "switch";
      }
      pkgs).overrideAttrs (prev: {
      nativeBuildInputs =
        prev.nativeBuildInputs
        ++ (with pkgs; [
          nh
          rom
          watchexec
          nushell
          flake-edit
          zmx
          jujutsu
          jjui
        ]);
    });
  };
}
