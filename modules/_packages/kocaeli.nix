{
  writeShellApplication,
  nh,
}:
writeShellApplication {
  name = "kocaeli";
  runtimeInputs = [nh];
  text =
    # bash
    ''
      nh darwin switch -H kocaeli
    '';
}
