{
  writeShellApplication,
  nh,
  jujutsu,
}:
writeShellApplication {
  name = "theutz";
  runtimeInputs = [nh jujutsu];
  text =
    # bash
    ''
      jj status --no-pager
      nh home switch -b backup -c theutz@kocaeli
    '';
}
