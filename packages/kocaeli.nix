{
  writeShellApplication,
  nh,
  jujutsu,
}:
writeShellApplication {
  name = "kocaeli";
  runtimeInputs = [nh jujutsu];
  text =
    # bash
    ''
      jj status --no-pager
      nh darwin switch -H kocaeli --ask
    '';
}
