{
  writeShellApplication,
  nh,
}:
writeShellApplication {
  name = "theutz";
  runtimeInputs = [nh];
  text =
    # bash
    ''
      nh home switch -b backup -c theutz@kocaeli
    '';
}
