{
  vimUtils,
  inputs,
}:
vimUtils.buildVimPlugin {
  pname = "jjui.nvim";
  version = "dirty";
  src = inputs.jjui-nvim;
  # src = fetchFromGitHub {
  #   owner = "HotThoughts";
  #   repo = "jjui.nvim";
  #   rev = "ad78d96ecd00b220f3325ee45f78de4cf18334f9";
  #   hash = "sha256-yxZ6wHdY68AzoHMb/8hTMoQOahhtSjZvt3Xi/ishWO8=";
  # };
}
