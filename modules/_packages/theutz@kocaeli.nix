{
  writeShellApplication,
  local,
}:
writeShellApplication {
  name = "theutz@kocaeli";
  runtimeInputs = with local; [
    kocaeli
    theutz
  ];
  text =
    # bash
    ''
      kocaeli
      theutz
    '';
}
