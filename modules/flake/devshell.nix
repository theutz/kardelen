{den, ...}: {
  perSystem = {pkgs, ...}: {
    devShells.default = (den.lib.nh.denShell {} pkgs).overrideAttrs (prev: {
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
