{den, ...}: {
  perSystem = {
    pkgs,
    self',
    ...
  }: {
    devShells.default = (den.lib.nh.denShell {
        fromFlake = true;
        defaultAction = "switch";
      }
      pkgs).overrideAttrs (_final: prev: {
      buildInputs =
        prev.buildInputs
        ++ (with pkgs; [
          nh
          rom
          watchexec
          nushell
          flake-edit
          zmx
          jujutsu
          jjui
          self'.packages.kalem
        ]);
    });
  };
}
