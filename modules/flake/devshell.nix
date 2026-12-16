{den, ...}: {
  perSystem = {
    pkgs,
    self',
    ...
  }: {
    devShells.default = (den.lib.nh.denShell {
        fromFlake = true;
        defaultAction = "switch";
        defaultArgs = ["--ask"];
      }
      pkgs).overrideAttrs (_final: prev: {
      NH_FLAKE = ".";
      buildInputs =
        prev.buildInputs
        ++ (with pkgs; [
          rom
          watchexec
          flake-edit
          jujutsu
          jjui
          self'.packages.kalem
        ]);
    });
  };
}
