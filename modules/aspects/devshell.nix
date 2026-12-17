{den, ...}: {
  # The default dev shell. An aspect's `devshell` class only reaches it through
  # the includes here; use `excludes` to drop something an include brings along.
  #
  # See https://numtide.github.io/devshell for the options.
  den.aspects.devshell = {
    includes = [den.aspects.sops];

    devshell = {
      pkgs,
      self',
      ...
    }: {
      env = [
        {
          name = "NH_FLAKE";
          value = ".";
        }
      ];

      packages =
        den.lib.nh.denApps {
          fromFlake = true;
          defaultAction = "switch";
          defaultArgs = ["--ask"];
        }
        pkgs
        ++ (with pkgs; [
          nh
          rom
          watchexec
          flake-edit
          jujutsu
          jjui
          self'.packages.kalem
        ]);
    };
  };
}
