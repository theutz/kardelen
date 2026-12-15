{
  inputs,
  pkgs,
  ...
}:
(inputs.nvf.lib.neovimConfiguration {
  inherit pkgs;
  modules = [(inputs.import-tree ./modules)];
}).neovim
# {
# 	perSystem = { pkgs, ... }: {
# 		packages.kalem = (inputs.nvf.lib.neovimConfiguration {
# 			inherit pkgs;
# 			modules = [ (inputs.import-tree ./_modules) ];
# 		}).neovim;
# 	};
# }
