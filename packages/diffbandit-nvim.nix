{
  vimUtils,
  inputs,
}:
vimUtils.buildVimPlugin {
  pname = "diffbandit.nvim";
  version = "dirty";
  src = inputs.diffbandit-nvim;
}
